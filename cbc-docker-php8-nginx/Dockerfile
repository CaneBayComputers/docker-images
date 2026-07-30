FROM ubuntu:noble

# Set the frontend to noninteractive to avoid interactive prompts during the build
ENV DEBIAN_FRONTEND=noninteractive

# Create a new user 'developer'
RUN useradd developer -U -m -s /bin/bash

# Update the package list
RUN apt-get update

# Install necessary packages for HTTPS and CA certificates
RUN apt-get -y install apt-transport-https ca-certificates curl unzip supervisor

# Update the package list again
RUN apt-get update

# Install PHP and related packages
RUN apt-get -y install \
    php \
    php-bcmath \
    php-cli \
    php-common \
    php-xdebug \
    php-fpm \
    php-gd \
    php-mongodb \
    php-opcache \
    php-curl \
    php-intl \
    php-mbstring \
    php-mysql \
    php-pgsql \
    php-redis \
    php-sqlite3 \
    php-soap \
    php-yaml \
    php-imagick \
    php-codesniffer \
    phpmd \
    php-zip \
    php-xml

# Install Nginx
RUN apt-get -y install nginx imagemagick

# Clean up the package lists
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# Copy Nginx configuration
COPY nginx/site.conf /etc/nginx/sites-enabled/default

# Expose port 80 to the outside world
EXPOSE 80

# Create the necessary directory for PHP
RUN mkdir -p /run/php/

# Install Node.js 22 LTS for Vite/npm builds (modern Laravel apps require it)
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && apt-get install -y nodejs
RUN corepack enable

# Update PHP configuration
RUN sed -i -e '/upload_max_filesize =/ s/= .*/= 128M/' /etc/php/8.3/fpm/php.ini
RUN sed -i -e '/post_max_size =/ s/= .*/= 128M/' /etc/php/8.3/fpm/php.ini
RUN sed -i -e '/memory_limit =/ s/= .*/= 512M/' /etc/php/8.3/fpm/php.ini
RUN sed -i -e '/display_errors =/ s/= .*/= On/' /etc/php/8.3/fpm/php.ini
RUN sed -i -e '/display_startup_errors =/ s/= .*/= On/' /etc/php/8.3/fpm/php.ini

# Copy Composer setup script
COPY composer/composer-setup.php /temp/composer-setup.php

# Install Composer
RUN php /temp/composer-setup.php --install-dir=/usr/bin --filename=composer && rm /temp/composer-setup.php

# Copy WP cli
COPY wp/wp-cli.phar /usr/local/bin/wp
RUN chmod +x /usr/local/bin/wp

# Copy PHP_CodeSniffer and PHPMD configuration (global, container-wide)
COPY php-codesniffer/phpcs-ruleset.xml /etc/phpcs-ruleset.xml
COPY php-codesniffer/phpmd.xml /etc/phpmd.xml
RUN chown -R developer:developer /home/developer

# Copy supervisor configuration files
COPY supervisor/supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY supervisor/laravel-worker.conf /etc/supervisor/conf.d/laravel-worker.conf

# Create supervisor log directory
RUN mkdir -p /var/log/supervisor

# Switch back to root to run services (since 'developer' might lack permissions)
USER root

# Start services with supervisor
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
