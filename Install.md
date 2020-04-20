Installing **Lychee 4** is simple to do. Follow the steps below to create your site or migrate from an existing **Lychee 3** installation.

*A quick CLI Copy-Paste guide for Debian is available here: [Install Steps on Debian Testing](https://github.com/LycheeOrg/Lychee-Laravel/wiki/Install-Steps-on-Debian-Testing)*

<!--ts-->
 * [0. Install dependencies](#0-install-dependencies)
 * [1. Clone the site to your server:](#1-clone-the-site-to-your-server)
 * [2. Go into the Lychee directory and run install the dependencies:](#2-go-into-the-lychee-directory-and-run-install-the-dependencies)
 * [3. Set storage permissions for uploads](#3-set-storage-permissions-for-uploads)
 * [3.5. Copy your pictures (migration v3 &rArr; v4)](#35-copy-your-pictures-migration-v3--v4)
 * [4. Set up the .env file](#4-set-up-the-env-file)
 * [5. Migrate the database](#5-migrate-the-database)
    * [6. Generate an application key](#6-generate-an-application-key)
 * [7. Configure your webserver](#7-configure-your-webserver)
    * [7.1 HTTPS](#71-https)
    * [7.2 PHP](#72-php)
    * [7.3 Hosting on cPanel](#73-hosting-on-cpanel)
    * [7.4 Edit nginx config (<em>only on nginx server</em>)](#74-edit-nginx-config-only-on-nginx-server)
 * [8. Access your website](#8-access-your-website)
 * [9. Remove debug mode](#9-remove-debug-mode)

<!-- Added by: biv, at: Sat 05 Oct 2019 12:51:04 PM CEST -->

<!--te-->

### 0. Install dependencies
Lychee requires:
* A web server (Apache, nginx, etc)
* A MySQL or MariaDB database (with a database and user already set up)
* PHP 7.3 or later with the following extensions: `session`, `exif`, `mbstring`, `gd`, `mysqli`, `json`, `xml`, `zip`, `pdo`, `tokenizer` and optionally, `imagick`. `composer` is also used to handle less common dependencies, like `php-ffmpeg` below.
* `ffmpeg` and `php-ffmpeg` to generate video thumbnails

On Debian (Buster or later) the PHP packages required are `libapache2-mod-php` or `php-fpm` depending on your webserver and `php-mbstring php-gd php-mysql php-json php-xml php-zip php-imagick composer`.

### 1. Clone the site to your server:
```
git clone --recurse-submodules https://www.github.com/LycheeOrg/Lychee-Laravel /var/www/Lychee
```
or download the release zipfile from the [Releases](https://github.com/LycheeOrg/Lychee-Laravel/releases) page.

### 2. Go into the Lychee directory and run install the dependencies:
```
cd Lychee-Laravel
composer install --no-dev
```

### 3. Set storage permissions for uploads
```
sudo chgrp www-data -R storage public/dist public/sym public/uploads
sudo chmod -R 775 storage/* app/* public/dist public/sym public/uploads bootstrap/
sudo chmod 775 .
```
Alternatively, set ownership to your web user with
```
sudo chown -R www-data:www-data .
```

### 3.5. Copy your pictures (migration v3 &rArr; v4)

If you have been using Lychee v3, copy the pictures from the `uploads/{big|medium...|thumb}` folders into `public/uploads/{big|medium...|thumb}`.
This will allow the migration to easily proceed.

### 4. Set up the `.env` file
```
cp .env.example .env
```
Edit it to be able to connect to your sql server:
```make
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=homestead
DB_USERNAME=homestead
DB_PASSWORD=secret
DB_DROP_CLEAR_TABLES_ON_ROLLBACK=false

# leave empty or delete the line for default (empty string).
DB_OLD_LYCHEE_PREFIX=
# DB_OLD_LYCHEE_PREFIX=someprefix_
```
If you are migrating from **Lychee 3** and used prefix in your tables, set `DB_OLD_LYCHEE_PREFIX` to that prefix.

### 5. Migrate the database
```
php artisan migrate
```
This will created the appropriate database for **Lychee 4** and migrate your data.

#### 6. Generate an application key
**Lychee 4** cookies are encrypted with it. For security reason, you will need to regenerate it.
```
php artisan key:generate
```

### 7. Configure your webserver

#### 7.1 HTTPS

HTTPS is strongly recommended for any public-facing installation. It is possible to obtain a free certificate from services such as [LetsEncrypt](https://letsencrypt.org/).

If you choose not to use HTTPS, you may need to disable or review the `Content-Security-Policy` header in Lychee's .htaccess file.

#### 7.2 PHP
To use Lychee without restrictions, we recommend to increase the values of the following properties in `php.ini`. If you are processing large photos or videos, you may need to increase them further.

```
max_execution_time = 200
post_max_size = 100M
upload_max_filesize = 20M
memory_limit = 256M
```

You might also take a look at the [FAQ](https://github.com/LycheeOrg/Lychee/wiki/FAQ#i-cant-upload-photos).

#### 7.3 Hosting on cPanel

If you're on shared hosting with cPanel, you may run into problems with the wrong PHP version being used which will cause the Composer dependencies to fail. Each hosting provider is different, so the steps below may vary.

If you're running PHP < 7.3, log into your cPanel and look for the **Software** section. Look for **MultiPHP Manager**. This is a utility that allows you to specify which PHP version to run for the domain or specific subdomains.

Set the PHP version to 7.3 for your Lychee install.

Try running `composer install --no-dev` again. If you still see an error, you can add the `--ignore-platform-reqs` flag to force the install.

#### 7.4 Edit nginx config (_only on nginx server_)

If you are running this project on nginx, make sure to add these rules to your vhosts nginx config inside the server section (see [#52](https://github.com/LycheeOrg/Lychee-Laravel/issues/52)):

``````
# serve static files directly
location ~* \.(jpg|jpeg|gif|css|png|js|ico|html)$ {
  access_log off;
  expires max;
  log_not_found off;
}

# sets the limit on uploaded file sized
client_max_body_size = 50M;

# removes trailing slashes (prevents SEO duplicate content issues)
if (!-d $request_filename)
{
  rewrite ^/(.+)/$ /$1 permanent;
}

# enforce NO www
if ($host ~* ^www\.(.*))
{
  set $host_without_www $1;
  rewrite ^/(.*)$ $scheme://$host_without_www/$1 permanent;
}

# unless the request is for a valid file (image, js, css, etc.), send to bootstrap
if (!-e $request_filename)
{
  rewrite ^/(.*)$ /index.php?/$1 last;
  break;
}

location / {
  try_files $uri $uri/ /index.php?$query_string;
}
``````

### 8. Access your website
When you load your site, you should be greeted with a screen to set the admin login and password.

### 9. Remove debug mode
Once you are set running, go back to `.env` and change
```
APP_DEBUG=true
```
to
```
APP_DEBUG=false
```
This will prevent the error screen to show in case of error and will just return a code 500.
