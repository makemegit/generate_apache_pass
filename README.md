# generate_apache_pass
Script for Adding/Updating directory password for Apache.

OS: Ubuntu

# USE
Download and run:
```
wget https://raw.githubusercontent.com/makemegit/generate_apache_pass/refs/heads/main/generate_apache_pass.sh
chmod +x generate_apache_pass.sh
./generate_apache_pass.sh
```

Before runing the script, check and change the variables:
```
# Variables
HTACCESS='/var/www/html/.htaccess'
PASSPATH='/var/www/.htpasswd'
APACHEUSER='www-data'
```
