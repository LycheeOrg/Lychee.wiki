The process without docker supports the migration pretty well.

First check the requirements (`session`, `exif`, `mbstring`, `gd`, `mysqli`, `json`, `xml`, `zip`, `pdo`, `tokenizer`)

Assuming the following tree:
```
/var/
  |- www/
         |- html/
              |- Lychee/
              |- <you are here in html>
```

You can do:
```sh
git clone https://github.com/LycheeOrg/Lychee Lychee-Laravel
cd Lychee-Laravel
# apply composer to install dependencies
composer install --no-dev
# move the pictures
mv ../Lychee/uploads/big/* public/uploads/big/
mv ../Lychee/uploads/medium/* public/uploads/medium/
mv ../Lychee/uploads/small/* public/uploads/small/
mv ../Lychee/uploads/thumb/* public/uploads/thumb/
```
From here there are two ways:

1. open `public/` with your browser and follow the steps.
2. apply the following steps in command line:
  ```
  # copy .env
  cp .env.example .env
  # edit dot env
  vim .env
  # don't forget [:] [q] to quit ;)
  php artisan migrate
  # generate a secure key to encrypt the cookies
  php artisan key:generate
  ```

And finally, make apache point to the `public/` directory and enjoy.

A more detailed procedure is described here: https://github.com/LycheeOrg/Lychee/wiki/Install

If you have an error 400, please read [this](https://github.com/LycheeOrg/Lychee/wiki/I-have-an-Error-404-when-I-open--gallery,-what-can-I-do%3F).