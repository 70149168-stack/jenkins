FROM nginxinc/nginx-unprivileged:alpine

USER root
COPY index.html /usr/share/nginx/html/index.html
RUN chmod 444 /usr/share/nginx/html/index.html
USER nginx

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
