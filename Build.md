### Dependencies

To rebuild the front end of Lychee (the CSS and JS), first you have to install the following dependencies:

- `node` [Node.js](http://nodejs.org) v5.7.0 or later
- `npm` [Node Packaged Modules](https://www.npmjs.org)

After installing [Node.js](http://nodejs.org) you can use the included `npm` package manager to download all dependencies:

```
git submodule init
git submodule update
cd public/Lychee-front/
npm install
```

### Build

The Gulpfile is located in `public/Lychee-front/` and can be executed using the `npm run compile` command.

### Watch for changes

While developing, you might want to use the following command to automatically build Lychee everytime you save a file:

```
npm start
```

### Update the source code

```
git pull
git submodule update
```

### Creating Pull Requests

Please be sure to submit any front end pull requests to [LycheeOrg/Lychee-front](https://github.com/LycheeOrg/Lychee-front).