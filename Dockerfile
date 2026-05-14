FROM php:8.1-apache

# Install required PHP extensions and dependencies
RUN apt-get update && apt-get install -y \
    libpng-dev libjpeg-dev libfreetype6-dev libzip-dev unzip curl \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd mysqli pdo pdo_mysql zip opcache \
    && a2enmod rewrite

# Download and extract OpenCart
ENV OPENCART_VERSION=4.0.2.3
RUN curl -Lo /tmp/opencart.zip https://github.com/opencart/opencart/archive/refs/tags/${OPENCART_VERSION}.zip \
    && unzip /tmp/opencart.zip -d /tmp/opencart \
    && cp -r /tmp/opencart/opencart-${OPENCART_VERSION}/upload/* /var/www/html/ \
    && rm -rf /tmp/opencart /tmp/opencart.zip

# Set permissions
RUN touch /var/www/html/config.php /var/www/html/admin/config.php \
    && chown www-data:www-data /var/www/html/config.php /var/www/html/admin/config.php \
    && chmod 666 /var/www/html/config.php /var/www/html/admin/config.php

RUN mkdir -p /var/www/html/image/cache \
    && mkdir -p /var/www/html/system/storage/cache \
    && mkdir -p /var/www/html/system/storage/logs \
    && mkdir -p /var/www/html/system/storage/download \
    && mkdir -p /var/www/html/system/storage/upload \
    && mkdir -p /var/www/html/system/storage/session \
    && chown -R www-data:www-data /var/www/html

EXPOSE 80