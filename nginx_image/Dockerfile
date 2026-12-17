FROM almalinux:9-minimal
RUN dnf install nginx -y
RUN rm -rf /usr/share/nginx/html/*
COPY index.html /usr/share/nginx/html