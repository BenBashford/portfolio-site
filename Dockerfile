FROM nginxinc/nginx-unprivileged:stable-alpine
LABEL org.opencontainers.image.source=https://github.com/BenBashford/portfolio-site
COPY site/ /usr/share/nginx/html/