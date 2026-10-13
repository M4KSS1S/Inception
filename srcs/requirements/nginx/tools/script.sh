#!/bin/bash
set -e

mkdir -p /etc/nginx/ssl

# Render the config template using the DOMAIN_NAME environment variable.
# Only the literal ${DOMAIN_NAME} is replaced, nginx variables ($uri, ...) are preserved.
sed "s|\${DOMAIN_NAME}|${DOMAIN_NAME}|g" \
    /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

if [ ! -f /etc/nginx/ssl/inception.crt ]; then
    openssl req -x509 -nodes -days 365 \
        -out /etc/nginx/ssl/inception.crt \
        -keyout /etc/nginx/ssl/inception.key \
        -subj "/CN=${DOMAIN_NAME}"
fi

exec nginx -g "daemon off;"
