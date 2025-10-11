# Imagen base de PHP con Apache
FROM php:8.2-apache

# Copiar solo el contenido de la carpeta web al contenedor
COPY web/ /var/www/html/

# Dar permisos y asegurar acceso
RUN chown -R www-data:www-data /var/www/html
RUN chmod -R 755 /var/www/html

# Exponer el puerto
EXPOSE 80

# Iniciar Apache
CMD ["apache2-foreground"]
