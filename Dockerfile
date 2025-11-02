# Paula Lopes - Coaching Educativo
# Dockerfile para Container
# Sistema de Blog e Newsletter

FROM php:8.1-apache

# Metadados
LABEL maintainer="Paula Lopes <coachpaulalopes@gmail.com>"
LABEL description="Sistema de Blog e Newsletter para Coaching Educativo"
LABEL version="1.0"

# Instalar dependências do sistema
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    libicu-dev \
    libxml2-dev \
    libonig-dev \
    libcurl4-openssl-dev \
    libssl-dev \
    git \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Instalar extensões PHP
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) \
        pdo \
        pdo_mysql \
        mbstring \
        gd \
        zip \
        intl \
        xml \
        curl \
        opcache

# Configurar PHP
COPY docker/php.ini /usr/local/etc/php/php.ini

# Configurar Apache
COPY docker/apache.conf /etc/apache2/sites-available/000-default.conf
RUN a2enmod rewrite ssl headers

# Instalar Composer (opcional)
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Definir diretório de trabalho
WORKDIR /var/www/html

# Copiar ficheiros da aplicação
COPY . .

# Definir permissões
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Expor porta
EXPOSE 80 443

# Comando de inicialização
CMD ["apache2-foreground"]
