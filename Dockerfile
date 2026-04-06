# Apache ki jagah FPM use karenge (Nginx ke liye best hai)
FROM php:8.2-fpm

# Extensions jo database ke liye zaroori hain
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Working directory set karein
WORKDIR /var/www/html

# Code copy karein
COPY ./html /var/www/html

# FPM default mein port 9000 par chalta hai (Internal use ke liye)
EXPOSE 9000
