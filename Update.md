### Update requirements

- Your system must comply with the latest [system requirements](Install) of Lychee-Laravel.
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
3. Execute `php artisan migrate`

### Update directly via the GUI

This requires:
-  `git` to be installed
- write access for your web user (`www-data` for apache2) to all the folders, files **and `.git/`**.
- `exec` to be available as a php function.
- `allow_online_git_pull` has to be set to `1`

#### 1. Go to your Diagnostic page and check for updates

Notice that *Lychee version (git)* tells you:
- the commit number &mdash; *"dfad796"*,
- which branch you are on &mdash; *"master"*,
- you do not have information if you are up to date or not &mdash; *"Data not in Cache"*.

However you should see a "check for Updates" button:

![](https://raw.githubusercontent.com/LycheeOrg/Lychee-Laravel/master/docs/images/update_1.png)

If you click on it, it will ask your server to check how far behind you are from the bleeding edge version of Lychee:

![](https://raw.githubusercontent.com/LycheeOrg/Lychee-Laravel/master/docs/images/update_2.png)

#### 2. Refresh your Diagnostic page

Notice that *Lychee version (git)* now tells you:
- that you are behind &mdash; "*1 commits behind master (dc5f03a)*"
- that the last check for update was done some times ago &mdash; "*(9 seconds ago)*"

![](https://raw.githubusercontent.com/LycheeOrg/Lychee-Laravel/master/docs/images/update_3.png)

#### 3. Apply the update

By clicking on *"Update available"* this will trigger server side a `git pull` and `artisan migrate`.

![](https://raw.githubusercontent.com/LycheeOrg/Lychee-Laravel/master/docs/images/update_4.png)

You can see the log result of the command line printed above the diagnostic information.
By default composer calls are disabled.

![](https://raw.githubusercontent.com/LycheeOrg/Lychee-Laravel/master/docs/images/update_5.png)

#### 4. Check for updates

We can once again check for updates:

![](https://raw.githubusercontent.com/LycheeOrg/Lychee-Laravel/master/docs/images/update_6.png)

![](https://raw.githubusercontent.com/LycheeOrg/Lychee-Laravel/master/docs/images/update_7.png)

And we are done. :+1: 

### Changelog

Take a look at the [Changelog](Changelog) to see what's new and to check for any actions that may be required.