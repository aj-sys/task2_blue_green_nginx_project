#!/bin/sh
set -e

# Copy template to default.conf
cp /etc/nginx/conf.d/conf.template /etc/nginx/conf.d/default.conf

# Start Nginx in foreground
nginx -g 'daemon off;'
