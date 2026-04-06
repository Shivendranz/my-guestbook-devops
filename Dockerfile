# Apache version best hai beginner ke liye (Nginx ki zaroorat nahi padti)
FROM php:8.2-apache

# Database extensions (Zaroori hain)
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Working directory set karein
WORKDIR /var/www/html

# Code copy karein (Check karo aapka folder 'html' hai ya 'src')
COPY ./html /var/www/html/

# Apache default mein port 80 par chalta hai
EXPOSE 80
