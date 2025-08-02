#!/bin/bash
# This script will obtain SSL certificates for fidevops.xyz using certbot

DOMAIN="fidevops.xyz"
EMAIL="sofoniasmengistu@gmail.com"
WEBROOT_PATH="/var/www/html"

# Start nginx to serve the challenge
( docker compose up -d nginx )

# Wait for nginx to be ready
sleep 5

docker compose run --rm certbot certonly --webroot --webroot-path=$WEBROOT_PATH \
  --email $EMAIL --agree-tos --no-eff-email -d $DOMAIN

# Reload nginx with the new certs
docker compose exec nginx nginx -s reload
