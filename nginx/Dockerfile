FROM nginx:alpine

# Copy configs
COPY nginx.conf /etc/nginx/nginx.conf
COPY conf.template /etc/nginx/conf.d/conf.template
COPY entrypoint.sh /entrypoint.sh

# Make entrypoint executable
RUN chmod +x /entrypoint.sh

# Use entrypoint
ENTRYPOINT ["/entrypoint.sh"]
