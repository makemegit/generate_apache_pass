#!/bin/bash
# 
## name: generate_apache_pass.sh
## Script for Adding/Updating directory password for Apache.
## by @makeme v.2025-08-27
#

# Variables
HTACCESS='/var/www/html/.htaccess'
PASSPATH='/var/www/.htpasswd'
APACHEUSER='www-data'

# -------------Let's Go!------------- #
# Prompt for username.
echo ""
read -p "Enter username: " USER

# Create/Fix the .htpasswd file.
touch $PASSPATH
chmod 644 $PASSPATH
chown -R $APACHEUSER:$APACHEUSER $PASSPATH

if grep -q $USER $PASSPATH
    then
        echo ""
        echo "Username >> $USER <<  already exist !!!"
        read -p "Do you want do Update the password (default:No) ? (yY/nN): " confirm && [[ $confirm == [yY] || $confirm == [yY] ]] || exit
    else
        echo "Cteating new user: $USER"
fi
# Create/Update user for authentication.
htpasswd $PASSPATH $USER 

# Check and add authentication directive to the .htaccess if needed.
echo ""
touch $HTACCESS
chmod 644 $HTACCESS
chown -R $APACHEUSER:$APACHEUSER $HTACCESS
echo "Checking the .htaccess file..."
if grep -q "AuthUserFile" $HTACCESS
then
    if grep -q $PASSPATH $HTACCESS
        then
            echo "The password file path in $HTACCESS is correct"
        else
            echo "The password file path in $HTACCESS is NOT correct !!!"
            echo ""
            echo "Failed!!!"
            echo ""
            exit
    fi
else
    echo "Adding authentication directive to the $HTACCESS ..."
    echo "# Restricted_Directory" >> $HTACCESS
    echo "AuthType Basic" >> $HTACCESS
    echo "AuthName Restricted_Content" >> $HTACCESS
    echo "AuthUserFile $PASSPATH" >> $HTACCESS
    echo "Require valid-user" >> $HTACCESS
fi
echo ""
echo "Success!!!"
echo ""

