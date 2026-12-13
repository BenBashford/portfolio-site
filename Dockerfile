FROM nginxinc/nginx-unprivileged:stable-alpine
LABEL org.opencontainers.image.source=https://github.com/BenBashford/portfolio-site

USER root
RUN alpine_ver="$(cut -d. -f1,2 /etc/alpine-release)" \
    && printf '%s\n' "@nginx https://nginx.org/packages/alpine/v${alpine_ver}/main" >> /etc/apk/repositories \
    && apk upgrade --no-cache \
    && apk add --upgrade --no-cache \
        nginx@nginx \
        nginx-module-geoip@nginx \
        nginx-module-image-filter@nginx \
        nginx-module-njs@nginx \
        nginx-module-xslt@nginx \
    && rm -f /etc/nginx/nginx.conf.apk-new /etc/nginx/conf.d/default.conf.apk-new
USER 101

COPY site/ /usr/share/nginx/html/