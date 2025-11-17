FROM php:8.2-apache

RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libxml2-dev \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    libicu-dev \
    libonig-dev \
    libpq-dev \
    && docker-php-ext-install mbstring intl zip xml soap gd pgsql pdo pdo_pgsql

RUN a2enmod rewrite
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf

WORKDIR /var/www/html

# Télécharge Moodle (branche stable 4.x)
RUN git clone -b MOODLE_404_STABLE https://github.com/moodle/moodle.git .

# crée moodledata (attention : éphémère sur free tier)
RUN mkdir /var/www/moodledata
RUN chown -R www-data:www-data /var/www/html /var/www/moodledata

EXPOSE 80
CMD ["apache2-foreground"]
