FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
RUN sed -i "s/listen       80;/listen       8080;/" /etc/nginx/conf.d/default.conf || true
EXPOSE 8080
CMD ["sh", "-c", "sed -i \"s/listen       8080;/listen       ${PORT:-8080};/\" /etc/nginx/conf.d/default.conf; nginx -g 'daemon off;'"]
