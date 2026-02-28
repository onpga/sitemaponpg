FROM nginx:alpine

# Copier le fichier sitemap.xml dans le répertoire de nginx
COPY sitemap.xml /usr/share/nginx/html/sitemap.xml

# Configurer nginx pour servir le sitemap.xml avec le bon Content-Type
RUN echo 'server { \
    listen 80; \
    server_name _; \
    location /sitemap.xml { \
        root /usr/share/nginx/html; \
        default_type application/xml; \
        add_header Content-Type "application/xml; charset=utf-8"; \
    } \
    location / { \
        return 404; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

