# Use official non-root Nginx image
FROM nginxinc/nginx-unprivileged:alpine

# Copy website files (as non-root user)
COPY --chown=nginx:nginx index.html /usr/share/nginx/html/index.html

# Expose port 8080 (non-root user port 80 bind nahi kar sakta)
EXPOSE 8080

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
