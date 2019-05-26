# Phpunit

Travis executes a bunch of tests, you can also test them yourselves:
```
./vendor/bin/phpunit
```

# Coding style

Our coding style is defined by the `.php-ps` file, it is mostly the Symfony style but we use tabs instead of spaces.

Before submitting a PR, we highly encourage you to do:
```
vendor/bin/php-cs-fixer fix --config=.php_cs
```
This will ensure that the code is consistent with our style.
