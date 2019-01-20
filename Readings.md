https://laravel.com/docs/5.7/artisan#programmatically-executing-commands
Might be of interest.

Also could be usefull:
```php
<?php


ini_set('error_reporting', E_ALL);
ini_set('display_errors', 'On');  //On or Off

// go to parent directory. In the case of Lychee it will be moving from /public to ./
chdir('..');

// this will create a test2.php file
$command = 'echo "<?php

echo \"hello world\";" > test2.php';

$output = array();
exec($command, $output);
print_r($output);

// clear array
$output = array();


// we now try to execute test2.php
// the point is to see if we can get to execute artisan from the web with exec
$command = 'php test2.php';
exec($command, $output);
print_r($output);
```