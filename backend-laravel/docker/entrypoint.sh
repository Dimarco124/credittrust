#!/bin/sh
set -e

cd /var/www

# Cache config, routes and views using runtime Render environment variables
php artisan config:cache
php artisan route:cache
php artisan view:cache

exec /usr/bin/supervisord -n -c /etc/supervisord.conf
