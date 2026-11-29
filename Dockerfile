FROM nginx:alpine

LABEL org.opencontainers.image.title="Giridharan DevOps Portfolio"
LABEL org.opencontainers.image.description="Static portfolio website served by Nginx"

COPY index.html /usr/share/nginx/html/index.html
COPY style.css /usr/share/nginx/html/style.css

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
