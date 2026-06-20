# cbc-docker-php8-nginx-vector

A thin child of [`canebaycomputers/cbc:nginx-php8`](../cbc-docker-php8-nginx) that adds
the image-processing binaries the **raster-to-vector** pipeline needs. Image tag:
`canebaycomputers/cbc:nginx-php8-vector`.

## What it adds over the base
- **rsvg-convert** (`librsvg2-bin`) — SVG → PNG rasterizer.
- **tesseract** (`tesseract-ocr`) — OCR (optional; remove if you don't need it).
- **vtracer** — raster → SVG tracer; the official prebuilt static (musl) Linux x86_64
  binary at `/usr/local/bin/vtracer` (no Rust toolchain in the image).

Everything else — nginx, php-fpm, the autostarting Laravel queue worker, `php-imagick`,
`imagemagick`/`convert`, composer, node — is inherited from the base image, so base
updates flow through on rebuild.

> Note: the vectorizer optimize step calls the **OpenAI Images API over HTTP**, not the
> codex CLI, so there is nothing host-bound in this image — it is fully self-contained.

## Build & push
```bash
./build_push.sh
```
Builds, tags as `canebaycomputers/cbc:nginx-php8-vector`, and pushes to Docker Hub.
