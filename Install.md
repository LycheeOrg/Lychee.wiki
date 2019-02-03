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
#### 7. Access your website
When you load your site, you should be greeted with a screen to set the admin login and password.

#### 8. Remove debug mode
Once you are set running, go back to `.env` and change
```
APP_DEBUG=true
```
to 
```
APP_DEBUG=false
```
This will prevent the error screen to show in case of error and will just return a code 500.
