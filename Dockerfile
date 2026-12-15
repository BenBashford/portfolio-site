FROM nginxinc/nginx-unprivileged:alpine3.24@sha256:b5047b9b76845eac124358373c6852377c52e4b05834a47647e955dd91cb8f1e

LABEL org.opencontainers.image.source=https://github.com/BenBashford/portfolio-site

USER root

RUN alpine_ver="$(cut -d. -f1,2 /etc/alpine-release)" \
    && printf '%s\n' "@nginx https://nginx.org/packages/alpine/v${alpine_ver}/main" >> /etc/apk/repositories \
    && apk add --no-cache \
        nginx@nginx=1.30.9-r1 \
        nginx-module-geoip@nginx=1.30.9-r1 \
        nginx-module-image-filter@nginx=1.30.9-r1 \
        nginx-module-njs@nginx=1.30.9.1.0.3-r1 \
        nginx-module-xslt@nginx=1.30.9-r1 \
        'brotli-libs>=1.2.1-r0' \
        'busybox>=1.37.0-r32' \
        'busybox-binsh>=1.37.0-r32' \
        'ssl_client>=1.37.0-r32' \
        'libcrypto3>=3.5.10-r0' \
        'libssl3>=3.5.10-r0' \
        'libexpat>=2.11.0-r0' \
        'libxml2>=2.13.9-r5' \
        'libxslt>=1.1.43-r4' \
        'musl>=1.2.6-r3' \
        'musl-utils>=1.2.6-r3' \
        'zlib>=1.4-r0' \
    && apk del --no-cache curl libcurl \
    && rm -f /usr/bin/wget /usr/bin/nc \
       /etc/nginx/nginx.conf.apk-new /etc/nginx/conf.d/default.conf.apk-new

USER 101

COPY site/ /usr/share/nginx/html/