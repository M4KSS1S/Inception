#!/bin/bash


mkdir -p /run/php
mkdir -p /var/www/html/wordpress

MYSQL_PASSWORD="$(cat /run/secrets/mysql_password)"
WORDPRESS_ADMIN_PASSWORD="$(cat /run/secrets/wordpress_admin_password)"
WORDPRESS_USER_PASSWORD="$(cat /run/secrets/wordpress_user_password)"

until mariadb -h mariadb -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE" -e "SELECT 1;" >/dev/null 2>&1
do
    echo "Waiting for MariaDB..."
    sleep 1
done

cd /var/www/html/wordpress

if [ ! -f "wp-load.php" ]; then
    wp core download --allow-root
fi

if [ ! -f "wp-config.php" ]; then
    wp config create \
        --dbname="$MYSQL_DATABASE" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$MYSQL_PASSWORD" \
        --dbhost="mariadb:3306" \
        --allow-root
fi

if ! wp core is-installed --allow-root; then
    wp core install \
    --url="$WORDPRESS_URL" \
    --title="$WORDPRESS_TITLE" \
    --admin_user="$WORDPRESS_ADMIN_USER" \
    --admin_password="$WORDPRESS_ADMIN_PASSWORD" \
    --admin_email="$WORDPRESS_ADMIN_EMAIL" \
    --skip-email \
    --allow-root
fi
if ! wp user get "$WORDPRESS_USER" --allow-root >/dev/null 2>&1; then
    wp user create \
    "$WORDPRESS_USER" \
    "$WORDPRESS_USER_EMAIL" \
    --user_pass="$WORDPRESS_USER_PASSWORD" \
    --role=author \
    --allow-root
fi

exec php-fpm8.2 -F