# Readings about Laravel

<!--ts-->
   * [Readings about Laravel](#readings-about-laravel)
         * [Brief introduction to Laravel](#brief-introduction-to-laravel)
         * [Laravel documentations](#laravel-documentations)
         * [Dynamic Dependent Injections](#dynamic-dependent-injections)
         * [Request validation via DDI](#request-validation-via-ddi)
         * [Artisan Commands](#artisan-commands)

<!-- Added by: biv, at: Sat 05 Oct 2019 12:51:03 PM CEST -->

<!--te-->


### Brief introduction to Laravel

Laravel is a MVC (Model-View-Controller) framework for PHP. Laravel process is as follows.

1. A Request is made, it goes through the routes.
2. The route decide which controller is being applied  
We apply a  middleware if requested (User Access verification mainly).
3. The controller makes calls to models which is hides the calls to the database through clever queries.
4. After applying logic, we return a view (template) or a JSON response.

The following figure illustrate the process.

![https://cdn.auth0.com/blog/laravel-auth/mvc-diagram.png](https://cdn.auth0.com/blog/laravel-auth/mvc-diagram.png)

Files of importance are located here:

- Routes: https://github.com/LycheeOrg/Lychee-Laravel/blob/master/routes/web.php
- Controllers: https://github.com/LycheeOrg/Lychee-Laravel/tree/master/app/Http/Controllers
- Middlewares: https://github.com/LycheeOrg/Lychee-Laravel/tree/master/app/Http/Middleware
- Models: https://github.com/LycheeOrg/Lychee-Laravel/tree/master/app
- Views: https://github.com/LycheeOrg/Lychee-Laravel/tree/master/resources/views

### Laravel documentations

- [Doc](https://laravel.com/docs/6.x/)
- [API](https://laravel.com/api/6.x/)
- [Best Practices](https://github.com/alexeymezenin/laravel-best-practices)

### Dynamic Dependent Injections

- http://pwm.github.io/dynamic-dependency-injection/

### Request validation via DDI

*See if we can apply this to the project*  
https://medium.com/@kamerk22/the-smart-way-to-handle-request-validation-in-laravel-5e8886279271

### Artisan Commands

Code:  
https://github.com/LycheeOrg/Lychee-Laravel/tree/master/app/Console/Commands

Also worth reading:  
https://laravel.com/docs/5.7/artisan#programmatically-executing-commands
