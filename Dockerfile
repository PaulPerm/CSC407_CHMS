# install apache from php
FROM php:8.4-apache

# system packages that composer needs plus a driver for PHP MySQL
RUN apt-get update && apt-get install -y git unzip libzip-dev \
 && docker-php-ext-install pdo_mysql zip

#laravel routng needs mod_reqrite
RUN a2enmod rewrite ssl

#apache config points the site at /public
COPY docker/apache/000-default.conf /etc/apache2/sites-available/000-default.conf

# copy composer in from its offical image
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html
COPY . .

#install php dependecies
RUN composer install --no-dev --optimize-autoloader --no-interaction

#apache runs as www-data and must be able to write logs and cache
RUN chown -R www-data:www-data storage bootstrap/cache

