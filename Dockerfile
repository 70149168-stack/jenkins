# Use official non-root Nginx image
FROM nginxinc/nginx-unprivileged:alpine

# Copy website files as read-only (owned by root, readable by nginx)
COPY --chown=root:root --chmod=444 index.html /usr/share/nginx/html/index.html

# Expose port 8080 (internal container port for non-root Nginx)
EXPOSE 8080

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
