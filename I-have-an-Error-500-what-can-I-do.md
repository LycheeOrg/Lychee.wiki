Those type of crash are the hardest to debug.

# I. Add Error reporting to Lychee

Edit the `.env` file and set `APP_DEBUG` to `true`,

Hopefully this will give you some info instead of a white screen in the response panel.

# II. Check the phpinfo

If you can log on to your server, then you can access: https://lychee.example.com/phpinfo
If this does not work, you can create a file containing just:
```php
<?php

phpinfo();
exit;
```
Accessing it will allow you to check what is enabled or not.