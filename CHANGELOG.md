# Changelog

## [1.0.9](https://github.com/svalbard-watch/swi-elevationapi/compare/1.0.8...1.0.9) (2026-12-29)


### Bug Fixes

* **deps:** bump regex ([#45](https://github.com/svalbard-watch/swi-elevationapi/issues/45)) ([03398da](https://github.com/svalbard-watch/swi-elevationapi/commit/03398da005bfbeb0aaf81670bfeb415c81624f2a))
* **docker:** rebuild the image for OS security fixes ([1271b58](https://github.com/svalbard-watch/swi-elevationapi/commit/1271b58a5af703e994c6605b6153ffa34eaff913))
* **docker:** rebuild the image for OS security fixes ([4226e79](https://github.com/svalbard-watch/swi-elevationapi/commit/4226e79b6c69d85d335e5f13c558dc42bbd24562))

## [1.0.8](https://github.com/svalbard-watch/swi-elevationapi/compare/1.0.7...1.0.8) (2026-12-25)


### Bug Fixes

* check the terrain archive against a known checksum ([25c5b7e](https://github.com/svalbard-watch/swi-elevationapi/commit/25c5b7ecb195728e5e3695daefed23e9edaa84ee))
* verify the terrain data before using it ([ad13571](https://github.com/svalbard-watch/swi-elevationapi/commit/ad13571ca0a4c639b4989345bd7907a425a2337d))

## [1.0.7](https://github.com/svalbard-watch/swi-elevationapi/compare/1.0.6...1.0.7) (2026-12-21)


### Bug Fixes

* **deps:** bump the weekly-deps group with 2 updates ([#39](https://github.com/svalbard-watch/swi-elevationapi/issues/39)) ([28d9b6d](https://github.com/svalbard-watch/swi-elevationapi/commit/28d9b6d4d4fe1394a029728163d783da8efd75e6))
* **nginx:** log requests without query, referrer or user agent ([38ea49d](https://github.com/svalbard-watch/swi-elevationapi/commit/38ea49d4e4a9bd47cf2208482413f3b95a69bb5c))
* **nginx:** log requests without query, referrer or user agent ([f36badc](https://github.com/svalbard-watch/swi-elevationapi/commit/f36badc4cae6f22eb8b1ea5f2818fb619e56e425))

## [1.0.6](https://github.com/svalbard-watch/swi-elevationapi/compare/1.0.5...1.0.6) (2026-12-21)


### Bug Fixes

* **docker:** rebuild the image for OS security fixes ([98d4b8a](https://github.com/svalbard-watch/swi-elevationapi/commit/98d4b8a25e508cf4405fafc9a1a244e7d2228ac2))
* **docker:** rebuild the image for OS security fixes ([09d7d68](https://github.com/svalbard-watch/swi-elevationapi/commit/09d7d6847a78cca859459888ef0fb14056196414))

## [1.0.5](https://github.com/svalbard-watch/swi-elevationapi/compare/1.0.4...1.0.5) (2026-12-15)


### Bug Fixes

* **deps:** bump regex ([#35](https://github.com/svalbard-watch/swi-elevationapi/issues/35)) ([f9dc698](https://github.com/svalbard-watch/swi-elevationapi/commit/f9dc6987f21cb75e0fea151d079dc6d0b2be951f))

## [1.0.4](https://github.com/svalbard-watch/swi-elevationapi/compare/1.0.3...1.0.4) (2026-12-09)


### Bug Fixes

* **docker:** rebuild the image for OS security fixes ([1203dc9](https://github.com/svalbard-watch/swi-elevationapi/commit/1203dc904226bf6ff2e5b2754cef25d9c2aad29e))
* **docker:** rebuild the image for OS security fixes ([4ff60da](https://github.com/svalbard-watch/swi-elevationapi/commit/4ff60da08c34713923bffa8da1cc2a5aadeabc3c))

## [1.0.3](https://github.com/svalbard-watch/swi-elevationapi/compare/1.0.2...1.0.3) (2026-12-07)


### Bug Fixes

* **docker:** upgrade OS packages in the runtime image ([7ab791b](https://github.com/svalbard-watch/swi-elevationapi/commit/7ab791bfab8f7af9156f95c7026626238764946c))

## [1.0.2](https://github.com/svalbard-watch/swi-elevationapi/compare/1.0.1...1.0.2) (2026-11-22)


### Bug Fixes

* keep OTD v1.9 ([4386b05](https://github.com/svalbard-watch/swi-elevationapi/commit/4386b05b2c24a898c8139506c60602e4061fb9d7))
* **vul:** update the docker file for vulnerabilities ([b3fbb4c](https://github.com/svalbard-watch/swi-elevationapi/commit/b3fbb4c7128d2c1d062d46f87dbea5defe32fd6a))
* **vul:** update the docker file for vulnerabilities ([597c21e](https://github.com/svalbard-watch/swi-elevationapi/commit/597c21e8fe19520a0232088e8bad04ae6e30ca54))

## [1.0.1](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/compare/1.0.0...1.0.1) (2026-10-11)


### Bug Fixes

* **docker:** stop uwsgi recycling workers after every request and drop the pylibmc noise ([05e7313](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/commit/05e73137ec531916e2e2369ddbfa33348eaf43d4))

## [1.0.0](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/compare/0.0.4...1.0.0) (2026-10-11)


### ⚠ BREAKING CHANGES

* **elevation:** the container listens on 5000 instead of 8080 and stores its data in /data. The legacy lookup response now has location.lat/lng instead of latitude/longitude and POST is not supported.

### Features

* **elevation:** replace Open-Elevation with Open Topo Data ([c4638b4](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/commit/c4638b49892dbaacea7434ed4daa23a220c28ece))


### Bug Fixes

* **security:** remove pip from the image and pin urllib3 2.8.0 ([f15cc59](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/commit/f15cc59518da1026c82171d73aa55e127a0b0240))


### Miscellaneous Chores

* release 1.0.0 ([db8feb9](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/commit/db8feb9fccc8be56ec6ecebc95018a2fc51a1881))

## [0.0.4](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/compare/0.0.3...0.0.4) (2026-09-07)


### Bug Fixes

* Enable semantic commits in renovate.json ([710e583](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/commit/710e58349adbc4689ae60955e375c57811c70338))

## [0.0.3](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/compare/0.0.2...0.0.3) (2026-08-29)


### Bug Fixes

* publish images as a same-run job instead of a separate tag trigger ([05367fa](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/commit/05367fa20d0f2311d3b8b744dedd6bb8f662a026))

## [0.0.2](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/compare/0.0.1...0.0.2) (2026-08-29)


### Bug Fixes

* add docker build check ahead of ongoing deployment work ([ade30d0](https://github.com/UNIS-Svalbard-Weather-Information/swi-elevationapi/commit/ade30d09f19a1e40f08db64c881b3de265cc371b))
