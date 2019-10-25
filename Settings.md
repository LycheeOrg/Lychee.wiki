<!--ts-->
<!--te-->

_Note: this page is still being worked on_

# Background

Virtually all Lychee settings are stored in the database, alongside the metadata of the images and albums. While all the settings can be changed using the web browser, some of them are featured in an easy-to-use high-level GUI whereas others require the use of a more textual, lower-level interface.

Settings are accessible to the administrator after logging in by clicking on the cogwheel icon in the top-left corner and selecting _Settings_ from the menu that pops up.

# Basic Settings

The following settings can be changed via the easy-to-use GUI.

### Login

The text input fields at the top of the page can be used to change the username and password of the current user.  These settings are available for non-administrator users as well, provided that their account is not restricted.  Current username and password must be provided for verification (with the exception of the administrator, who does not need to provide the username).

### Sorting

Changes the order in which albums/subalbums and photos are displayed.

Albums can be sorted by their _Creation Time_, _Title_, _Description_, _Public_ status, and the earliest and latest _Take Date_ of the photos inside the album.

Photos can be sorted by their _Upload Time_, _Take Date_ (extracted from the metadata inside the file such as EXIF), _Title_ (which defaults to the file name), _Description_, _Public_ status, _Star_ (favorite) status, and _Photo Format_.

Order can be either _Ascending_ or _Descending_.

Textual fields (_Title_, _Description_) are sorted case-insensitively and using natural ordering (`9` precedes `10`, etc.).

### Dropbox Key

This key is required to use the _Import from Dropbox_ feature of Lychee. You can get your personal drop-ins app key from the [Dropbox website](https://www.dropbox.com/developers/apps/create).

### Language

Changes the language of the Lychee user interface.

### License

Sets the license of any _subsequently uploaded or imported_ photos.  [Need help choosing?](https://creativecommons.org/choose/)

### Layout

Selects the layout of the photos inside the albums. Available options include:
* _Square thumbnails_: The photos will be laid out in a uniform grid, using a square thumbnail crop from the center of each photo.
* _With aspect, justified_: The photos will be displayed as thumbnails that inherit the originals' aspect ratio; each row will be scaled up or down to ensure that the photos are justified to both margins.
* _With aspect, unjustified_: The photos will be displayed as thumbnails that inherit the originals' aspect ratio; all photos will have the same height, therefore the rows will not be justified to the right margin.

Note: the albums/subalbums are always laid out using the _Square thumbnails_ layout.

### Public search

Determines whether the search bar is available when nobody is logged in (in the public mode).

### Overlay

Determines if an overlay with metadata is displayed at the bottom of the screen in the photo view. The overlay can display the following data:
* _Photo EXIF data_: shutter speed, aperture value, ISO value, focal length, and lens used
* _Photo description_
* _Photo date taken_

Note that these settings determine the defaults but the person viewing the gallery is free to override them. The overlay can be toggled on/off by clicking on the image in the photo view, and the data displayed can be changed using the `o` [keyboard shortcut](../Keyboard-Shortcuts).

### Maps

Determines the availability of the standalone map view as well as the small map preview in the info sidebar in the photo view.  Maps can be enabled just for the logged-in users or also in the public mode.  The standalone map view can display photos from the current album only or also including its subalbums.

Note that enabling the maps adds a viewing-time dependency of your gallery on an external server belonging to the map tile provider and, in the process, leaks coarse location data to that provider. You can choose between several available map tile providers.  All the providers use the OpenStreetMap data [© OpenStreetMap contributors](https://www.openstreetmap.org/copyright).

# CSS Personalization

Much of the appearance of the Lychee web interface is determined by the CSS.  The bottom of the basic settings screen features a text input field where custom CSS can be entered to tweak the Lychee user interface.  Effective use of this feature requires the knowledge of CSS and the internals of the Lychee front end ([source code](https://github.com/LycheeOrg/Lychee-front)), which go beyond the scope of this document, but check the [FAQ](../FAQ) for some examples.

# Full Settings

Clicking _More_ at the bottom of the basic settings screen brings up the full settings, where every configuration option from the database can be modified. This is a low-level interface so be careful what you are doing! Any modifications made are validated and take effect after clicking on the _Save my modification, I accept the Risk!_ button at the bottom of the screen.

## Admin

### version

Lychee version number. _Do not change it_

#### `username` and `password`

The administrator's username and password, encoded using `bcrypt`. If you ever forget either of them and can't access your gallery, see [this FAQ](../FAQ#how-to-reset-username-and-password).

#### `check_for_updates`

#### `dropbox_key`

#### `api_key`

#### `allow_online_git_pull` and `force_migration_in_production`

#### `gen_demo_js`

## Config

#### `site_title`

#### `site_copyright_enable`, `site_copyright_begin`, and `site_copyright_end`

#### `additional_footer_text`

#### `display_social_in_gallery`

#### `public_search`

#### `hide_version_number`

#### `downloadable`

#### `raw_formats`

#### `zip64`

#### `force_32bit_ids`

## Gallery

#### `sorting_Photos_col`, `sorting_Photos_order`, `sorting_Albums_col`, and `sorting_Albums_order`

#### `lang`

#### `layout`

#### `image_overlay` and `image_overlay_type`

#### `default_license`

#### `full_photo`

#### `photos_wraparound`

## Image Processing

#### `imagick`

#### `skip_duplicates`

#### `small_max_width` and `small_max_height`

#### `medium_max_width` and `medium_max_height`

#### `compression_quality`

#### `delete_imported`

#### `thumb_2x`, `small_2x`, and `medium_2x`

## Mod Frame

#### `Mod_Frame`

#### `Mod_Frame_refresh`

## Mod Map

#### `map_display` and `map_display_public`

#### `map_provider`

#### `map_include_subalbums`

## Mod Welcome

#### `landing_page_enable`

#### `landing_owner`

#### `landing_title` and `landing_subtitle`

#### `landing_facebook`, `landing_flickr`, `landing_twitter`, `landing_instagram`, and `landing_youtube`

#### `landing_background`

## Smart Albums

#### `public_recent`

#### `recent_age`

#### `public_starred`

## Symbolic Link

#### `SL_enable` and `SL_for_admin`

#### `SL_life_time_days`