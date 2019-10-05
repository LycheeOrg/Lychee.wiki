<!--ts-->
   * [I. CI &amp; Phpunit](#i-ci--phpunit)
   * [II. Coding style](#ii-coding-style)

<!-- Added by: biv, at: Sat 05 Oct 2019 12:51:02 PM CEST -->

<!--te-->

# I. CI & Phpunit

Travis executes a bunch of tests, you can also test them yourselves:
```
./vendor/bin/phpunit
```

# II. Coding style

Our coding style is defined by the `.php-ps` file, it is mostly the Symfony style but we use tabs instead of spaces.

Before submitting a PR, we highly encourage you to do:
```
./vendor/bin/php-cs-fixer fix --config=.php_cs
```
This will ensure that the code is consistent with our style.

In order to make this less constraining, you can copy the `pre-commit` file in the root into the `.git/hooks` folder. This will execute the fixer to keep the consistency.

Our current configuration can be found [here](https://github.com/LycheeOrg/Lychee-Laravel/blob/master/.php_cs).
For details about the options you can have a look at the [php-cs-fixer-configurator](https://mlocati.github.io/php-cs-fixer-configurator)
