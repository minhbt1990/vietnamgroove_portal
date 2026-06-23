FROM amqamq/phalcon:7.2-fpm-alpine

ENV TZ=Asia/Ho_Chi_Minh

# Set working directory
WORKDIR /var/www

# Add user for laravel application
#RUN groupadd -g 1000 www
#RUN useradd -u 1000 -ms /bin/bash -g www www

# Copy existing application directory contents
COPY . /var/www

# Copy existing application directory permissions
#COPY --chown=www:www . /var/www

# Change current user to www
#USER www