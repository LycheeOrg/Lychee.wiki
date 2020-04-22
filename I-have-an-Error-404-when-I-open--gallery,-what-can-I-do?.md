> I followed the documentation, but there is no screen to set the admin login and password.
> All I get is the demo screen with John Smith's cat. I will attach a [screenshot.](https://imgur.com/a/dSRpLwb) (I would upload it to my site, but, you know へ‿(ツ)‿ㄏ)
> 
> I've tried it with every version from 4.0.0 to 4.0.2, but it will just take me to the John Smith screen everytime. It is a beautiful cat tho.

That is a nasty [error](https://github.com/LycheeOrg/Lychee/issues/494) and is quite hard to debug.

# I. Check that Apache directory policy

It should allow `.htaccess` override.

```apache
<Directory /path/to/your/lychee>
	Options Indexes FollowSymLinks
	AllowOverride All
	Require all granted
</Directory>
```

## II. If problem persists...

Open an [issue](https://github.com/LycheeOrg/Lychee/issues)