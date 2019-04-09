### Update requirements

- Your system must comply with the latest [system requirements](Installation) of Lychee-Laravel.
- Ensure that you are using the version 4 of Lychee. Updates from older version of Lychee are more complex.

### Update with `git`

Fully updating Lychee-Laravel with `git` is the easiest way:

```sh
# download the lastest files
git pull
# update the dependencies
git submodule update
composer install --no-dev
# apply the database migration
php artisan migrate
```

In most cases the following are enough:
```sh
git pull
php artisan migrate
```

### Update manually

1. Download the [newest Version](https://github.com/LycheeOrg/Lychee-Laravel/releases)
2. Replace all existing files, excluding `uploads/` and `dist/user.css`

### Changelog

Take a look at the [Changelog](Changelog) to see what's new and to check for any actions that may be required.
