# API Functions

**NOT COMPLETE**

The current API provide the following calls to `php/index.php` and sub subsequently as `POST` requests.
See https://github.com/LycheeOrg/Lychee-Laravel/blob/master/routes/web.php

|      Function           |  Arguments  |   Action    |
|:------------------------|:------------|:------------|
| `Session::init`         |                                                   |             |
| `Session::login`        | `user`, `password`                                |             |
| `Session::logout`       |                                                   |             |
| `Albums::get`           |                                                   |             |
| `Album::get`            | `albumID`                                         |             |
| `Album::getPublic`      | `albumID`                                         |             |
| `Album::add`            | `title`, `parent_id`                              |             |
| `Album::setTitle`       | `albumIDs`, `title`                               |             |
| `Album::setDescription` | `albumID`, `description`                          |             |
| `Album::setPublic`      | `albumID`, `password`, `visible`, `downloadable`  |             |
| `Album::delete`         | `albumIDs`                                        |             |
| `Album::merge`          | `albumIDs`                                        |             |
| `Photo::get`            | `albumID`, `photoID`                              |             |
| `Photo::setTitle`       | `photoIDs`, `title`                               |             |
| `Photo::setDescription` | `photoID`, `description`                          |             |
| `Photo::setStar`        | `photoIDs`                                        |             |
| `Photo::setPublic`      | `photoID`                                         |             |
| `Photo::setAlbum`       | `photoIDs`, `albumID`                             |             |
| `Photo::setTags`        | `photoIDs`, `tags`                                |             |
| `Photo::add`            | `albumID`, `0`, `0.*`                             |             |
| `Photo::delete`         | `photoIDs`                                        |             |
| `Photo::duplicate`      | `photoIDs`                                        |             |
| `Settings::setLogin`    | `username`, `password`                            |             |
| `Settings::setSorting`  | `typeAlbums`, `orderAlbums`, `typePhotos`, `orderPhotos`            |             |
