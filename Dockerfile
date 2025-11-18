FROM php:8.3-fpm

# Install system dependencies and PHP extensions required by Moodle
COPY custom-php.ini /usr/local/etc/php/conf.d/custom.ini
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libxml2-dev \
    libzip-dev \
    unzip \
    git \
	curl \
    mariadb-client \
    && docker-php-ext-install -j$(nproc) gd exif mysqli pdo pdo_mysql zip xml intl soap opcache

WORKDIR /var/www/html


# Copy Moodle source directly into image
COPY ./moodle /var/www/html

# Copy php.ini and other tuning
COPY php.ini /usr/local/etc/php/conf.d/99-custom.ini

# Set permissions
RUN chown -R www-data:www-data /var/www/html