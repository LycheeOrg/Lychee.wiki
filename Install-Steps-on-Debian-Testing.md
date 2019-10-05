This will summarize the steps to install **Lychee-v4** from a blank Debian installation.

<!--ts-->
      * [1. Base dependencies:](#1-base-dependencies)
      * [2. Create the database and user.](#2-create-the-database-and-user)
      * [3. Install the files](#3-install-the-files)
      * [4. Getting Apache to run](#4-getting-apache-to-run)
      * [5. Enjoy Lychee v4](#5-enjoy-lychee-v4)

<!-- Added by: biv, at: Sat 05 Oct 2019 12:47:20 PM CEST -->

<!--te-->

While Lychee-v4 works on 32bit systems, we do recommend the use of a 64bit OS and PHP.

## 1. Base dependencies:

```sh
sudo apt update
sudo apt install libapache2-mod-php7.3
sudo apt install git
sudo apt install php7.3-mysql
sudo apt install php7.3-imagick
sudo apt install php7.3-mbstring
sudo apt install php7.3-json
sudo apt install php7.3-gd
sudo apt install php7.3-xml
sudo apt install php7.3-zip
sudo apt install mariadb-server
sudo apt install composer
```

## 2. Create the database and user.

Access the sql server.
```sh
mysql
```

Create the database and users:
```sql
create database lychee;
CREATE USER lychee@localhost IDENTIFIED BY 'password';
GRANT ALL ON lychee.* TO lychee@localhost WITH GRANT OPTION;
FLUSH PRIVILEGES;
exit;
```

## 3. Install the files

Clone the repo
```sh
cd /var/www/html
git clone --recurse-submodules https://github.com/LycheeOrg/Lychee-Laravel.git
```
or download the release zipfile from the [Releases](https://github.com/LycheeOrg/Lychee-Laravel/releases) page.

Set things up:
```sh
cd Lychee-Laravel
cp .env.example .env
# edit .env to match the parameters

# install php libraries.
composer install --no-dev

# generate the key (to make sure that cookies cannot be decrypted etc)
./artisan key:generate

# migrate the database
./artisan migrate

sudo chown -R www-data:www-data storage/* app/* dist/* public/uploads
```

## 4. Getting Apache to run

Laravel requires mode rewrite to be enabled:
```
a2enmod rewrite
```

add to `/etc/apache2/apache2.conf`
```
<Directory /var/www/html/Lychee-Laravel>
	Options Indexes FollowSymLinks
	AllowOverride All
	Require all granted
</Directory>
```

create `example.com.conf` in `/etc/apache2/site-available/`
```
<VirtualHost *:80>
	ServerName example.com

	DocumentRoot /var/www/html/Lychee-Laravel/public

	ErrorLog ${APACHE_LOG_DIR}/error.log
	CustomLog ${APACHE_LOG_DIR}/access.log combined
</VirtualHost>
```

Enable the site:
```
a2ensite `example.com.conf`
```

Restart apache2:
```sh
systemctl restart apache2
```

## 5. Enjoy Lychee v4

Use your favorite browser and access your Lychee server (e.g. via `http://localhost/Lychee-Laravel/public` or `example.com`).
