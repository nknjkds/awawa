#!/bin/bash



# Quick-Install made by Vssrtje.
# https://t.me/vssrtjepanels





# Install required items.
sudo apt update && sudo apt upgrade -y
sudo apt install apache2 -y
sudo apt-get install mysql-server mysql-client -y
sudo mysql_secure_installation
sudo apt install php libapache2-mod-php php-common php-mbstring php-xmlrpc php-mbstring php-soap php-gd php-xml php-intl php-mysql php-cli php-zip php-curl -y
sudo apt-get update
sudo apt-get install phpmyadmin -y
echo "Include /etc/phpmyadmin/apache.conf" | sudo tee -a /etc/apache2/apache2.conf
sudo service apache2 restart


# MySQL setup for phpMyAdmin - [ IMPORTANT! CHANGE THIS TO YOUR LOGIN/PASS ]
sudo mysql --user=root <<EOF
CREATE USER 'PhpUsername'@'localhost' IDENTIFIED BY 'PhpPassword';
GRANT ALL PRIVILEGES ON *.* TO 'PhpUsername'@'localhost' WITH GRANT OPTION;
FLUSH PRIVILEGES;
EOF



# Continue With Installing items.
sudo a2enmod rewrite
sudo service apache2 restart
sudo apt-get install nano -y
sudo sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf
sudo apt-get update
sudo apt-get install software-properties-common -y
sudo add-apt-repository ppa:certbot/certbot -y
sudo apt-get update
sudo apt install unzip -y
sudo apt-get install certbot python3-certbot-apache -y
sudo chmod 777 -R /var/www/html
sudo service apache2 restart



# Completed Message x)
echo -e "\n\n\n\n\033[0;32mV3B | Setup completed successfully!\033[0m"
echo -e "\n\n\033[0;32mCertbot for SSL has to be done manually.\033[0m"
echo -e "\033[0;32mSuccess Soldaat!\033[0m\n\n"



# Obtain SSL certificate (replace <yourdomain.com> with your domain)
# sudo certbot --apache -d yourdomain.com