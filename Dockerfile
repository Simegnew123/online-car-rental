FROM php:8.2-apache

# Install PDO MySQL extension and dependencies
RUN docker-php-ext-install pdo pdo_mysql

# Enable Apache mod_rewrite for .htaccess
RUN a2enmod rewrite headers

# Configure Apache to allow .htaccess overrides
RUN sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf

# Set ServerName to suppress warnings
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf

# Copy application files
COPY . /var/www/html/

# Create upload directories and set permissions
RUN mkdir -p /var/www/html/uploads/cars /var/www/html/uploads/licenses /var/www/html/uploads/receipts
RUN chown -R www-data:www-data /var/www/html/uploads
RUN chmod -R 775 /var/www/html/uploads

# Copy startup script
COPY render-start.sh /render-start.sh
RUN chmod +x /render-start.sh

EXPOSE 80

CMD ["/render-start.sh"]
