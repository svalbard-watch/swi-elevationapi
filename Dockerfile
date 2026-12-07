# Open Topo Data (https://www.opentopodata.org) publishes no image, only a Dockerfile, so this
# one builds it from the upstream source at a pinned release and adds GDAL for the DTM
# preparation (prepare-data.sh). Follows upstream's docker/Dockerfile, with a current Python
# and current dependencies (requirements.txt).
ARG PYTHON_IMAGE=python:3.14.10-slim-trixie@sha256:9aaa474097d094040649f2162a627c0049b408f52138d980916788d80f04802f
# Open Topo Data v1.9.0
ARG OTD_REF=e93ff94ae530b7abccebf03889b06a7c72dfeea0

FROM scratch AS otd-source
ARG OTD_REF
ADD https://github.com/ajnisbet/opentopodata.git#${OTD_REF} /

FROM ${PYTHON_IMAGE} AS builder
RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc libc6-dev zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*
COPY requirements.txt /requirements.txt
RUN pip wheel --no-cache-dir --wheel-dir=/wheels -r /requirements.txt

FROM ${PYTHON_IMAGE}
# The upgrade picks up Debian security fixes newer than the pinned base image.
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && apt-get install -y --no-install-recommends \
        ca-certificates curl gdal-bin inotify-tools jq memcached nginx supervisor unzip \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /wheels /wheels
# pip is removed afterwards: nothing installs at runtime, and its vendored copies of msgpack,
# urllib3 and others are what vulnerability scanners flag.
RUN pip install --no-cache-dir --no-index --find-links=/wheels /wheels/*.whl \
    && rm -rf /wheels \
    && python -m pip uninstall -y pip

WORKDIR /app
COPY --from=otd-source / /app/
# v1.9.0 calls DatasetReader.index() with arrays, which since rasterio 1.4 only handles scalars
# (upstream master has not fixed this properly yet). rasterio.transform.rowcol() does the same
# lookup for arrays. The build fails if the line is gone, so remove this patch once OTD_REF is
# bumped to a release that works with current rasterio.
RUN grep -q 'f.index(xs, ys, op=_noop)' opentopodata/backend.py \
    && grep -q '^import rasterio' opentopodata/backend.py \
    && sed -i 's/f\.index(xs, ys, op=_noop)/rasterio.transform.rowcol(f.transform, xs, ys, op=_noop)/' opentopodata/backend.py

# uwsgi recycles a worker once its address space passes `reload-on-as` (512 MB upstream). Current
# numpy/rasterio/GDAL libraries are already above that at start-up, so every worker was killed
# and respawned after one or two requests. Resident memory (`reload-on-rss`) stays limited.
RUN grep -q '^reload-on-as' docker/uwsgi.ini && sed -i '/^reload-on-as/d' docker/uwsgi.ini

# Open Topo Data's memcached only caches tile lookups for datasets made of many files; this
# service has a single raster. Disabling it also avoids a pylibmc failure on Python 3.13+.
ENV DISABLE_MEMCACHE=1

# Service configuration: dataset list, nginx with the /api/ aliases, and the data preparation.
RUN rm -f /etc/nginx/sites-enabled/default
COPY nginx.conf /etc/nginx/conf.d/nginx.conf
COPY config.yaml /app/config.yaml
COPY datasets.json /opt/datasets.json
COPY prepare-data.sh /opt/prepare-data.sh
RUN chmod +x /opt/prepare-data.sh \
    && cp /app/docker/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

ENV CURL_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt \
    GDAL_DISABLE_READDIR_ON_OPEN=TRUE \
    GDAL_NUM_THREADS=ALL_CPUS \
    GDAL_CACHEMAX=512

# The prepared datasets live here (shared volume). prepare-data.sh fills it before the server starts.
VOLUME /data

EXPOSE 5000
CMD ["sh", "/app/docker/run.sh"]
