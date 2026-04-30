FROM php:8.1-apache

# 1. Install MySQL extension
RUN docker-php-ext-install mysqli && docker-php-ext-enable mysqli

# 2. Copy ONLY the Backend folder contents to the web server root
# This ensures index.php and other logic are in the right place
COPY BackEnd/ /var/www/html/

# 3. If you need the Frontend files accessible to the PHP server:
# COPY FrondEnd/ /var/www/html/FrondEnd/

EXPOSE 80