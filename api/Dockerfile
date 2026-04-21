# -------------------------------
# Multi Stage Build to optimize image size
# -------------------------------
# -------------------------------
# Stage 1: Install Composer dependencies
# -------------------------------
FROM composer:2.7 AS vendor

WORKDIR /app

# Force PHP platform version (VERY IMPORTANT)
COPY composer.json composer.lock ./

RUN composer config platform.php 8.2

RUN composer install --no-dev --optimize-autoloader --no-scripts

# Copy full app
COPY . .

RUN composer dump-autoload --optimize

# -----------------------------
# Stage 2: PHP-FPM Runtime
# -----------------------------
FROM php:8.2-fpm

RUN apt-get update && apt-get install -y \
    git curl zip unzip libpng-dev libonig-dev libxml2-dev \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd

WORKDIR /var/www

COPY --from=vendor /app /var/www

RUN chown -R www-data:www-data /var/www \
    && chmod -R 775 /var/www/storage /var/www/bootstrap/cache

COPY docker/php/local.ini /usr/local/etc/php/conf.d/local.ini

EXPOSE 9000

CMD ["php-fpm"]