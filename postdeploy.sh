#!/bin/bash

# Install dependencies
composer install --optimize-autoloader --no-dev

# Generate key if not exists
if [ -z "$APP_KEY" ]; then
    php artisan key:generate
fi

# Cache config
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Run migrations if database is ready
if [ ! -z "$DB_HOST" ]; then
    php artisan migrate --force
fi

echo "Deployment completed successfully!"
