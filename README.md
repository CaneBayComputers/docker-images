# docker-images

Cane Bay Computers' base Docker images (used by [Podium](https://github.com/CaneBayComputers/podium-cli)
and friends). Each subdirectory builds and pushes one image to Docker Hub via its
`build_push.sh`.

| Directory | Image | Purpose |
|---|---|---|
| `cbc-docker-php8-nginx` | `canebaycomputers/cbc:nginx-php8` | PHP 8.3 + nginx + php-fpm + Laravel queue worker (Laravel / WordPress) |
| `cbc-docker-php8-nginx-vector` | `canebaycomputers/cbc:nginx-php8-vector` | php8 base **+ raster→vector tooling** (rsvg-convert, tesseract, vtracer) |
| `cbc-docker-node-nginx` | `canebaycomputers/cbc:nginx-node` | Node + nginx |
| `cbc-docker-python3-nginx` | `canebaycomputers/cbc:nginx-python3` | Python 3 + nginx |

`*-vector` is a thin child of the php8 image — it inherits everything and only adds the
image-processing binaries the raster-to-vector pipeline shells out to.

## Build & push an image
```bash
cd <image-dir>
./build_push.sh
```
