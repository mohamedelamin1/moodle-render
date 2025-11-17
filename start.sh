#!/bin/bash
chown -R www-data:www-data /var/www/html /var/www/moodledata
apache2-foreground
