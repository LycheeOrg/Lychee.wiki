Installing Lychee 4 is simple to do. Follow the steps below to create your site (or migrate from an existing Lychee site).

1. Clone the site to your server with `git clone --recurse-submodules`, or download the release zipfile from the Releases page.
2. `cd` into the Lychee directory and run `composer install --no-dev` to install dependencies.
3. Set storage permissions for uploads with `chmod -R 775 storage/* app/* public/uploads`
   - Alternatively, set ownership to your web user with `chown www-data:www-data storage/* app/* public/uploads`
4. Set up the `.env` file with `cp .env.example .env`
   - If you're migrating Lychee, edit `DB_DATABASE`, `DB_USERNAME`, and `DB_PASSWORD` to migrate photos.
5. Run `php artisan migrate`
6. Generate an application key with `php artisan key:generate`

When you load your site, you should be greeted with the login screen.
