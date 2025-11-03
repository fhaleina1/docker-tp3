# Étape 1 : on part de l'image officielle PHP-FPM
FROM php:8.2-fpm

# Étape 2 : on installe l'extension mysqli
RUN docker-php-ext-install mysqli

# Étape 3 (optionnelle) : on définit le répertoire d'application
WORKDIR /app
