# raster-to-vector pipeline image.
#
# A THIN CHILD of canebaycomputers/cbc:nginx-php8 — it inherits everything the base
# provides (nginx, php-fpm, the autostarting Laravel queue worker, php-imagick,
# imagemagick/convert, composer, node) and only adds the extra image-processing
# binaries the vectorizer pipeline shells out to:
#   - rsvg-convert (SVG -> PNG)        librsvg2-bin
#   - tesseract    (OCR; optional)     tesseract-ocr
#   - vtracer      (raster -> SVG)     prebuilt static musl binary, no Rust toolchain
#
# Because it's a child layer, base updates (PHP patches, etc.) flow through on rebuild.
FROM canebaycomputers/cbc:nginx-php8

ENV DEBIAN_FRONTEND=noninteractive

# rsvg-convert + tesseract (imagemagick / php-imagick already come from the base image).
RUN apt-get update \
    && apt-get -y install librsvg2-bin tesseract-ocr \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# VTracer CLI — prebuilt static (musl) Linux x86_64 binary; the tarball is just `vtracer`.
RUN curl -fsSL https://github.com/visioncortex/vtracer/releases/download/0.6.4/vtracer-x86_64-unknown-linux-musl.tar.gz \
    | tar -xz -C /usr/local/bin vtracer \
    && chmod +x /usr/local/bin/vtracer

# nginx/php-fpm/supervisor CMD is inherited from the base image — nothing to override.
