# API Functions

The current API provide the following entry points:
See:
- https://github.com/LycheeOrg/Lychee-Laravel/blob/master/routes/web.php
- https://github.com/LycheeOrg/Lychee-Laravel/blob/master/routes/admin.php

## TOC

- [`php/index.php`, `/api/Session::init`](#phpindexphp-apisessioninit)
- [`/api/Session::login`](#apisessionlogin)
- [`/api/Session::logout`](#apisessionlogout)
- [`/api/Albums::get`](#apialbumsget)
- [`/api/Albums::getPositionData`](#apialbumsgetpositiondata)
- [`/api/Album::get`](#apialbumget)
- [`/api/Album::getPositionData`](#apialbumgetpositiondata)
- [`/api/Album::getPublic`](#apialbumgetpublic)
- [`/api/Album::add`](#apialbumadd)
- [`/api/Album::setTitle`](#apialbumsettitle)
- [`/api/Album::setDescription`](#apialbumsetdescription)
- [`/api/Album::setPublic`](#apialbumsetpublic)
- [`/api/Album::delete`](#apialbumdelete)
- [`/api/Album::merge`](#apialbummerge)
- [`/api/Album::move`](#apialbummove)
- [`/api/Album::setLicense`](#apialbumsetlicense)
- [`/api/Album::getArchive`](#apialbumgetarchive)
- [`/api/Frame::getSettings`](#apiframegetsettings)
- [`/api/Photo::get`](#apiphotoget)
- [`/api/Photo::getRandom`](#apiphotogetrandom)
- [`/api/Photo::setTitle`](#apiphotosettitle)
- [`/api/Photo::setDescription`](#apiphotosetdescription)
- [`/api/Photo::setStar`](#apiphotosetstar)
- [`/api/Photo::setPublic`](#apiphotosetpublic)
- [`/api/Photo::setAlbum`](#apiphotosetalbum)
- [`/api/Photo::setTags`](#apiphotosettags)
- [`/api/Photo::add`](#apiphotoadd)
- [`/api/Photo::delete`](#apiphotodelete)
- [`/api/Photo::duplicate`](#apiphotoduplicate)
- [`/api/Photo::setLicense`](#apiphotosetlicense)
- [`/api/Photo::getArchive`](#apiphotogetarchive)
- [`/api/Photo::clearSymLink`](#apiphotoclearsymlink)
- [`/api/Sharing::List`](#apisharinglist)
- [`/api/Sharing::ListUser`](#apisharinglistuser)
- [`/api/Sharing::Add`](#apisharingadd)
- [`/api/Sharing::Delete`](#apisharingdelete)
- [`/api/Settings::setLogin`](#apisettingssetlogin)
- [`/api/Import::url`](#apiimporturl)
- [`/api/Import::server`](#apiimportserver)
- [`/api/User::List`](#apiuserlist)
- [`/api/User::Save`](#apiusersave)
- [`/api/User::Delete`](#apiuserdelete)
- [`/api/User::Create`](#apiusercreate)
- [`/api/Logs`](#apilogs)
- [`/api/Logs::clearNoise`](#apilogsclearnoise)
- [`/api/Diagnostics`](#apidiagnostics)
- [`/api/Diagnostics::getSize`](#apidiagnosticsgetsize)
- [`/Logs`](#logs)
- [`/api/Logs::clear`](#apilogsclear)
- [`/Diagnostics`](#diagnostics)
- [`/Update`](#update)
- [`/api/Update::Apply`](#apiupdateapply)
- [`/api/Update::Check`](#apiupdatecheck)
- [`/api/search`](#apisearch)
- [`/api/Settings::setSorting`](#apisettingssetsorting)
- [`/api/Settings::setLang`](#apisettingssetlang)
- [`/api/Settings::setLayout`](#apisettingssetlayout)
- [`/api/Settings::setPublicSearch`](#apisettingssetpublicsearch)
- [`/api/Settings::setImageOverlay`](#apisettingssetimageoverlay)
- [`/api/Settings::setDefaultLicense`](#apisettingssetdefaultlicense)
- [`/api/Settings::setMapDisplay`](#apisettingssetmapdisplay)
- [`/api/Settings::setMapDisplayPublic`](#apisettingssetmapdisplaypublic)
- [`/api/Settings::setMapProvider`](#apisettingssetmapprovider)
- [`/api/Settings::setMapIncludeSubalbums`](#apisettingssetmapincludesubalbums)
- [`/api/Settings::setLocationDecoding`](#apisettingssetlocationdecoding)
- [`/api/Settings::setLocationShow`](#apisettingssetlocationshow)
- [`/api/Settings::setLocationShowPublic`](#apisettingssetlocationshowpublic)
- [`/api/Settings::setCSS`](#apisettingssetcss)
- [`/api/Settings::getAll`](#apisettingsgetall)
- [`/api/Settings::saveAll`](#apisettingssaveall)
- [`/api/Settings::setOverlayType`](#apisettingssetoverlaytype)
- [`/api/Settings::setDropboxKey`](#apisettingssetdropboxkey)


***

#### `php/index.php`, `/api/Session::init`

- **POST** request
- 0 arguments
- no CSRF protection
- Returns the server informations, including the locale translations.

***

#### `/api/Session::login`

- **POST** request
- ```php
  $request->validate([
    'user' => 'required',
    'password' => 'required',
  ]);
  ```
- Returns `true` if login was successful, `false` otherwise.

***

#### `/api/Session::logout`

- **POST** request
- 0 arguments
- Returns `true` and log out (flush Session variables)

***

#### `/api/Albums::get`

- **POST** request
- 0 arguments

***

#### `/api/Albums::getPositionData`

- **POST** request
- 0 arguments

***

#### `/api/Album::get`

- **POST** request
- *read* protection
- ```php
	$request->validate(['albumID' => 'string|required']);
  ```

***

#### `/api/Album::getPositionData`

- **POST** request
- *read* protection

***

#### `/api/Album::getPublic`

- **POST** request
- ```php
  $request->validate([
    'albumID' => 'string|required',
    'password' => 'string|nullable',
  ]);
  ```

***

#### `/api/Album::add`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'title' => 'string|required|max:100',
    'parent_id' => 'int|nullable',
  ]);
  ```

***

#### `/api/Album::setTitle`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'albumIDs' => 'string|required',
    'title' => 'string|required|max:100',
  ]);
  ```

***

#### `/api/Album::setDescription`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'albumID' => 'integer|required',
    'description' => 'string|nullable|max:1000',
  ]);
  ```

***

#### `/api/Album::setPublic`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'albumID' => 'integer|required',
    'public' => 'integer|required',
    'visible' => 'integer|required',
    'downloadable' => 'integer|required',
    'share_button_visible' => 'integer|required',
    'full_photo' => 'integer|required',
  ]);
  ```

***

#### `/api/Album::delete`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'albumIDs' => 'string|required',
  ]);
  ```

***

#### `/api/Album::merge`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'albumIDs' => 'string|required',
  ]);
  ```
- the first id is the destination, the following contains the merged albums.

***

#### `/api/Album::move`

- **POST** request
- *upload* protection
- ```php
  $request->validate(['albumIDs' => 'string|required']);
  ```
  - the first id is the destination, the following contains the moved albums.

***

#### `/api/Album::setLicense`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'albumID' => 'required|string',
    'license' => 'required|string',
  ]);
  ```
- License is one of the following: `none`, `reserved`, `CC0`, `CC-BY`, `CC-BY-ND`, `CC-BY-SA`, `CC-BY-ND`, `CC-BY-NC-ND`, `CC-BY-NC-SA`

***

#### `/api/Album::getArchive`

- **GET** request
- *read* protection
- ```php
  $request->validate([
    'albumIDs' => 'required|string',
  ]);
  ```

***

#### `/api/Frame::getSettings`

- **POST** request

***

#### `/api/Photo::get`

- **POST** request
- *read* protection
- ```php
  $request->validate([
    'photoID' => 'string|required',
  ]);
  ```

***

#### `/api/Photo::getRandom`

- **POST** request

***

#### `/api/Photo::setTitle`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoIDs' => 'required|string',
    'title' => 'required|string|max:100',
  ]);
  ```

***

#### `/api/Photo::setDescription`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoID' => 'required|string',
    'description' => 'string|nullable',
  ]);
  ```

***

#### `/api/Photo::setStar`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoIDs' => 'required|string',
  ]);
  ```

***

#### `/api/Photo::setPublic`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoID' => 'required|string',
  ]);
  ```

***

#### `/api/Photo::setAlbum`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoIDs' => 'required|string',
    'albumID' => 'required|string',
  ]);
  ```

***

#### `/api/Photo::setTags`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoIDs' => 'required|string',
    'tags' => 'string|nullable',
  ]);
  ```

***

#### `/api/Photo::add`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'albumID' => 'string|required',
    '0' => 'required',
  ]);
  ```
- the `0` argument contains the file to upload.

***

#### `/api/Photo::delete`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoIDs' => 'required|string',
  ]);
  ```

***

#### `/api/Photo::duplicate`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoIDs' => 'required|string',
    'albumID' => 'string',
  ]);
  ```

***

#### `/api/Photo::setLicense`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'photoID' => 'required|string',
    'license' => 'required|string',
  ]);
  ```
- License is one of the following: `none`, `reserved`, `CC0`, `CC-BY`, `CC-BY-ND`, `CC-BY-SA`, `CC-BY-ND`, `CC-BY-NC-ND`, `CC-BY-NC-SA`


***

#### `/api/Photo::getArchive`

- **GET** request
- *read* protection
- ```php
  $request->validate([
    'photoIDs' => 'required|string',
    'kind' => 'nullable|string',
  ]);
  ```
- Kind is one of the following: `FULL`, `LIVEPHOTOVIDEO`, `MEDIUM2X`, `MEDIUM`, `SMALL2X`, `SMALL`, `THUMB2X`, `THUMB`

***

#### `/api/Photo::clearSymLink`

- **GET** request
- *admin* protection

***

#### `/api/Sharing::List`

- **POST** request
- *upload* protection

***

#### `/api/Sharing::ListUser`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'albumIDs' => 'string|required',
  ]);
  ```

***

#### `/api/Sharing::Add`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'UserIDs' => 'string|required',
    'albumIDs' => 'string|required',
  ]);
  ```

***

#### `/api/Sharing::Delete`

- **POST** request
- *upload* protection

- ```php
  $request->validate([
    'ShareIDs' => 'string|required',
  ]);
  ```

***

#### `/api/Settings::setLogin`

- **POST** request

- ```php
  $request->validate([
    'username' => 'required|string',
    'password' => 'required|string',
  ]);
  $oldPassword = $request->has('oldPassword') ? $request['oldPassword']
  : '';
  $oldUsername = $request->has('oldUsername') ? $request['oldUsername']
  : '';
  ```

***

#### `/api/Import::url`

- **POST** request
- *upload* protection
- ```php
  $request->validate([
    'url' => 'string|required',
    'albumID' => 'string|required',
  ]);
  ```

***

#### `/api/Import::server`

- **POST** request
- *admin* protection

- ```php
  $request->validate([
    'path' => 'string|required',
    'albumID' => 'int|required',
    'delete_imported' => 'int',
  ]);
  ```
- delete_imported takes value `0` or `1`

***

#### `/api/User::List`

- **POST** request
- *upload* protection

***

#### `/api/User::Save`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'id' => 'required',
    'username' => 'required|string|max:100',
    'upload' => 'required',
    'lock' => 'required',
  ]);
  ```

***

#### `/api/User::Delete`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'id' => 'required',
  ]);
  ```

***

#### `/api/User::Create`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'username' => 'required|string|max:100',
    'password' => 'required|string|max:50',
    'upload' => 'required',
    'lock' => 'required',
  ]);
  ```

***

#### `/api/Logs`

- **POST** request
- *admin* protection

***

#### `/api/Logs::clearNoise`

- **POST** request
- *admin* protection

***

#### `/api/Diagnostics`

- **POST** request

***

#### `/api/Diagnostics::getSize`

- **POST** request

***

#### `/Logs`

- **GET** request
- *admin* protection

***

#### `/api/Logs::clear`

- **GET** request
- *admin* protection

***

#### `/Diagnostics`

- **GET** request

***

#### `/Update`

- **GET** request
- *admin* protection

***

#### `/api/Update::Apply`

- **POST** request
- *admin* protection

***

#### `/api/Update::Check`

- **POST** request
- *admin* protection

***

#### `/api/search`

- **POST** request
- ```php
  $request->validate([
    'term' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setSorting`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'typeAlbums' => 'required|string',
    'orderAlbums' => 'required|string',
    'typePhotos' => 'required|string',
    'orderPhotos' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setLang`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'lang' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setLayout`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'layout' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setPublicSearch`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'public_search' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setImageOverlay`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'image_overlay' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setDefaultLicense`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'license' => 'required|string',
  ]);
  ```
- License is one of the following: `none`, `reserved`, `CC0`, `CC-BY`, `CC-BY-ND`, `CC-BY-SA`, `CC-BY-ND`, `CC-BY-NC-ND`, `CC-BY-NC-SA`

***

#### `/api/Settings::setMapDisplay`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'map_display' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setMapDisplayPublic`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'map_display_public' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setMapProvider`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'map_provider' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setMapIncludeSubalbums`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'map_include_subalbums' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setLocationDecoding`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'location_decoding' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setLocationShow`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'location_show' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setLocationShowPublic`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'location_show_public' => 'required|string',
  ]);
  ```

***
#### `/api/Settings::setCSS`

- **POST** request
- *admin* protection
- ```php
  $request->validate(['css' => 'nullable|string']);
  ```

***

#### `/api/Settings::getAll`

- **POST** request
- *admin* protection

***

#### `/api/Settings::saveAll`

- **POST** request
- *admin* protection
- ```php
  foreach (
    $request->except([
      '_token', 'function', '/api/Settings::saveAll',
    ]) as $key => $value
  ) {
    $value = ($value == null) ? '' : $value;
    $no_error &= Configs::set($key, $value);
  }
  ```

***

#### `/api/Settings::setOverlayType`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'image_overlay_type' => 'required|string',
  ]);
  ```

***

#### `/api/Settings::setDropboxKey`

- **POST** request
- *admin* protection
- ```php
  $request->validate([
    'key' => 'string|nullable',
  ]);
  ```
