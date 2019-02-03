Installing **Lychee 4** is simple to do. Follow the steps below to create your site (or migrate from an existing **Lychee 3** installation).

#### 1. Clone the site to your server:
```
git clone --recurse-submodules https://www.github.com/LycheeOrg/Lychee-Laravel
```
or download the release zipfile from the Releases page.

#### 2. Go into the Lychee directory and run install the dependencies:
```
cd Lychee-Laravel
composer install --no-dev
```

#### 3. Set storage permissions for uploads
```
sudo chmod -R 775 storage/* app/* public/uploads
```
Alternatively, set ownership to your web user with
```
sudo chown -R www-data:www-data storage/* app/* public/uploads
```
#### 4. Set up the `.env` file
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

#### 5. Migrate the database
```
php artisan migrate
```
This will created the appropriate database for **Lychee 4** and migrate your data.

#### 6. Generate an application key
**Lychee 4** cookies are encrypted with it. For security reason, you will need to regenerate it.
```
php artisan key:generate
```

#### 7. Edit nginx config (_only on nginx server_)

If you are running this project on nginx, make sure to add these rules to your vhosts nginx config inside the server section (see [#52](https://github.com/LycheeOrg/Lychee-Laravel/issues/52)):

``````
# serve static files directly
location ~* \.(jpg|jpeg|gif|css|png|js|ico|html)$ {
  access_log off;
  expires max;
  log_not_found off;
}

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

#### 8. Access your website
When you load your site, you should be greeted with a screen to set the admin login and password.

#### 9. Remove debug mode
Once you are set running, go back to `.env` and change
```
APP_DEBUG=true
```
to
```
APP_DEBUG=false
```
This will prevent the error screen to show in case of error and will just return a code 500.
