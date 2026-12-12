# Site statique servi par Caddy. Railway fournit le port dans $PORT.
FROM caddy:2-alpine
COPY index.html /srv/index.html
COPY assets /srv/assets
CMD caddy file-server --root /srv --listen :${PORT:-8080}
