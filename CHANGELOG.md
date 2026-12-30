# Changelog

## 1.21.0

### Added

- Added multi-backend support for AudioSilo and Storyteller servers alongside Audiobookshelf, including automatic server detection and multi-account switching
- Added support for favourites, up next queue, upcoming releases with calendar feeds, household listening shelves, dynamic shelves and server layout sync where supported
- Added book ratings, reading statuses and external companion work metadata matching on item details
- Added Storyteller read-aloud alignment tools, send to e-reader support and server import rules
- Added bulk tagging, item merging, library facet filtering and resumable book uploads

### Changed

- Updated Prevent sleep on desktop to keep the computer awake during playback while allowing the screen to turn off or lock
- Reworked library, player, reader, upload and settings workflows around capability-driven backend adapters so available controls match the active server
- Improved account switching
- Improved book detail layout, pinned and favourite shelf handling and compact upload workspace spacing

### Fixed

- Fixed drag-only seek bar mode triggering seeks on tap and cleaned up pending seek timers on disposal
- Fixed startup offline sync replay dropping work before the active account finished loading

## 1.20.0

### Added

- Preparations to support AudioSilo and Storyteller servers
- Added Italian translations
- (Android Automotive OS) Added sync and playback options for Drive and Park

### Changed

- Batch loading for pinned episodes on Audiobookshelf 2.39+

### Fixed

- Fixed missed offline sessions on startup and retried pending progress after interrupted connections
- Preserved newer seeks while a previous update was still syncing
- Kept pinned episodes visible when a batch response was incomplete and a full refresh failed
- (Android Automotive OS) Kept Park responsive during sync and preserved progress refresh before resuming in Drive
- (Wear OS) Fixed sync after seeking while paused
- Corrected month names in the yearly rewind
- (Android) Fixed notification controls and navigation on older devices
- (Linux) Fixed a potential crash on Arch and CachyOS

## 1.19.0

### Added

- (Android Auto, Android Automotive OS, CarPlay) Added playback queue browsing and chapter
- (Android, iOS) Added configurable library shortcuts to the app icon menu by @anstosa
- Added deep links to open libraries, items and app pages, or start audiobook and podcast episode playback
- Added an option to remember the sort order in each library by @anstosa
- Added an HTML mode for editing item descriptions
- Added player timeline options to adjust elapsed and remaining time for playback speed, place the chapter timeline below the book timeline and require dragging to seek

### Fixed

- (Android Automotive OS) Fixed missing cover images

## 1.18.2

Sorry for the many updates! This release ensures that downloads are cleaned up correctly and can be re-added, for example, after reinstalling the app. It also allows items to be linked to existing downloads, including those in custom download locations, as long as the folder name matches the item ID and the filenames remain unchanged or/and with the correct sidecar.

Additionally, this update resolves any remaining download-related issues for users who previously had version 1.18.0 installed.

### Added

- Added download recovery to find and restore local downloads missing from the library
- Added offline access to downloads when signing in again is required

### Fixed

- Fixed sign-in and session refresh issues while preserving local account data
- Fixed access to existing downloads after changes to the default download folder

## 1.18.1

### Fixed

- Fixed saved accounts, settings and downloads appearing missing after updating to 1.18.0

### Changed

- Restores the original local database when available. Changes saved in the separate 1.18.0 database are not merged.

## 1.18.0

### Added

- (Wear OS) Added standalone sign-in, library browsing and playback without phone pairing
- Added German translations and an option to follow the system language
- Added proper settings search
- Added file uploads to existing books
- Added controls to set listening progress and started and finished dates
- Added an option to mark the current book or podcast episode as finished from the player menu
- Added indicators for missing or invalid library items
- Added an option to start playback from local progress without waiting for the server
- Added experimental tools to rename a series across its books and find and delete overly long listening sessions
- Added bulk audiobook chapter matching and quick chapter matching in the chapter editor

### Fixed

- (Android) Fixed playback getting stuck when seeking and improved recovery from playback failures
- (Windows) Fixed text-to-speech startup and crashes when closing the app
- (Linux) Fixed Flatpak startup
- Improved listening progress synchronization and prevented queued sync requests from accumulating

### Changed

- Redesigned the interface with Material 3 Expressive controls, fields and menus
- Reorganized settings with clearer account, server and device scopes
- Redesigned the user and library switchers
- (Wear OS) Redesigned browsing and playback with configurable cover grids, backgrounds and scrolling
- (Windows) Updated the audio playback backend
- Improved library loading, search, caching and statistics calculations
- Improved volume slider interaction

## 1.17.0

### Added

- Added UPnP casting support
- Added settings backup and restore
- Added controls to view and manage collection and playlist memberships from book details
- Smart downloads can now be triggered by listening progress and configured with more filters
- Option to prevent audio clipping during playback

### Fixed

- Improved listening history updates and synchronization
- Fixed sign-in and playback with custom server headers on Wear OS

### Changed

- Reworked smart download planning and download management
- Improved collection and playlist loading with pagination and synchronized membership updates
- Improved Android Auto and Wear OS playback and browsing

## 1.16.0

### Added

- Added chapter editor
- Added file details
- Added search within EPUB and PDF books
- Added third party TTS provider
- Integrated playback with media player
- Added an in-app changelog

### Fixed

- Listening progress now retries loading when the server becomes reachable after an offline or failed startup
- Improved final progress syncing when a book finishes or playback moves to the next queued item

### Changed

- Redesign of the ebook reader
- Redesign of the book details page
- Improved the item editor layout to match new Audiobookshelf design
- Integrated read-aloud and embedded book narration with player controls and sleep timers

## 1.15.0

### Added

- (Android) Added optional MP3 index seeking
- (Android Automotive OS) Added Download section and action
- (Android Automotive OS/Android Auto) Added support for library icons in the media browser

### Fixed

- (Windows) Fixed audio playback compatibility issues
- (Windows) Fixed EPUB reader crash
- (Android Automotive OS) Improved initial loading
- (Android Auto) Improved Continue refresh after finishing a book
- Fixed an error when logging out of the last stored user
- Fixed a race that could discard fetched listening progress during first login
- Smart downloads now skip items without downloadable files instead of stopping the remaining downloads
- (Android) transcoding after unexpected runtime errors

### Changed

- (Android Automotive OS) Server updates remain connected while the app is in the background, and collection and playlist changes refresh the media browser
- (Android Automotive OS) Disabled automatic playback resume on app startup

## 1.14.1

### Fixed

(iOS) SSO login should now work again

## 1.14.0

### Fixed

- Fixed downloads showing incorrect number of files
- Improved download progress updates
- Fixed listening progress disappearing during refresh or reconnect
- Improved playback progress and sync when switching items
- Failed audio streams now reload and retry from the current position
- (Windows) Improved EPUB reader startup and error reporting

### Added

- Sleep timers now have the option to pause at the end of chapters
- Added automatic sleep timer settings for chapters
- Added an option to restart listening sessions at midnight
- Added download management to view, download or delete individual files and download missing files
- Audiobook downloads can now start from the current file or download a chosen number of files
- Partially downloaded audiobooks now use local files where available and stream missing files when online
- Download status and progress are now shown on library items and podcast episodes
- (Desktop) Added back and forward navigation with keyboard shortcuts and mouse buttons, plus shortcuts for search, refresh and settings
- (Desktop) Remember window position, size and maximized state across launches
- (Windows) Added signed MSIX
- (Android) Added support for Live Updates

### Changed

- Refreshing now also fetches the latest progress from the server

## 1.13.0

### Fixed

- Fixed the Play button getting stuck in a loading state while casting
- (Android, iOS) Added safe areas around dialogues. Prevents overlapping with naviagtion bars
- Fixed a bug where opening a narrator could result in an empty/broken view
- Improved sync (pull) performance

### Added

- Smart Downloads now support the latest episodes for podcasts
- Added Continue Reading as a section for the shelf
- Added a setting to sync the latest progress when opening the app (may increase data usage)
- Pulling down on a shelf or library item now refreshes progress from the server
- (Android, iOS) Added a setting to choose whether playback pauses or continues during notifications and similar interruptions
- (@Kyomorie) (Android) Added support for update notifications

## 1.12.0

### Added

- You can now pin audiobooks, books, podcast and episodes to the shelf (this is on device only for now)
- Pressing play on a podcast now plays episodes
- Clicking on a podcast episodes now brings you to the episode you clicked on

### Fixed

- Wrong placeholder for downloading
- (Linux) Header should now match system theme
- Starting playback via widget/bluethoot from a cold boot should now fetch the correct progress
- Visual fixes for episode view on mobile

- Some minor dep upgrades

## 1.11.0

### Added

- ARM builds for Linux
- Sleeptimer has an option to show where it started the next time you listen
- Save last podcast sorting
- (Android Automotive OS) Reworked how login initially works
- Allow skipping to be handled as seeking for headphones
- Added transcoding support when device cannot play the file (not downloads for now, will follow)

## 1.10.1

### Fixed

- (Android Automotive OS) Hopeful compliance with Android Automotive OS (again). Improved login flow

The following patchnotes are for the 1.10.0 release which was accidentally published after the release

### Added

- The auto-queue is now "infinite" instead of manually loading more items
- auto queue improvements, especially for podcasts
- Auto-downloads. You can now create custom download profiles to automatically download series or other categories such as the Continue listening view
- Add auth codes to easily onboard new users with passwordless login or just fast track adding all server information
- Added arm64 builds for Flatpak

### Fixed

- (Android) Downloads saved to custom download location showing no cover
- Increased podcast scroll and view performance. Very fast scrolling (like dragging the scrollbar and moving around very fast) might have worse performance, but general scrolling should be much better now.
- Some subtitle improvements for the player and fallback to .txt subtitles
- (Linux) Wallet that became unavailable now does not clear the current user
- Check if the server is reachable only if valid domain is entered
- When online, but the server is reachable you now do not have to wait until the requests times out

## 1.10.0

Upgrades dependencies

### Added

- The auto-queue is now "infinite" instead of manually loading more items
- auto queue improvements, especially for podcasts
- Auto-downloads. You can now create custom download profiles to automatically download series or other categories such as the Continue listening view
- Add auth codes to easily onboard new users with passwordless login or just fast track adding all server information
- Added arm64 builds for Flatpak

### Fixed

- (Android) Downloads saved to custom download location showing no cover
- Increased podcast scroll and view performance. Very fast scrolling (like dragging the scrollbar and moving around very fast) might have worse performance, but general scrolling should be much better now.
- Some subtitle improvements for the player and fallback to .txt subtitles
- (Linux) Wallet that became unavailable now does not clear the current user
- Check if the server is reachable only if valid domain is entered
- When online, but the server is reachable you now do not have to wait until the requests times out

## 1.9.0

This release upgrades to Flutter 3.47

### Added

- Encoder now defaults to copy when already acc or opus
- Running encoding tasks are now clickable and single file status can be shown
- Replaced cached_network_image with way faster cached_network_image_ce package, which should make browsing even faster
- Dynamic subtitles for library items, series and authors
- Better text, UI quality for desktop platforms due to Flutter upgrade
- macOS now gets published as a signed DMG file
- Setting to play random episodes for podcasts, collections and playlists

### Fixed

- If an book has been deleted it now redirects correctly
- Progress listened in the background now correctly updates the progress in all views
- Closing the session now only overwrites newer progress if unsynced progress is still queued
- Clicking on other overlapping context menus now does not hide the mini player
- Author covers now only get fetched when there should be a cover available

## 1.8.0

### Added

- Zooming for the reader

### Changed

- Added a completly new player design, which now is enabled by default. You can always switch back to the custom design via the settings. Some custom designs may need to be changed due to some changes for the seek and control buttons.
- Bookmarks have been reworked and should be more clear now
- Added new events for the local history and redesigned the local history to be more clear and easier to use
- Speed can now also be set to sub 0.1 increments

## 1.7.0

### Added

- (Linux) Support for Volume boost
- Added Latest Episodes

### Fixed

- (Android) Fixed a playback crash when registering audio effects on some devices
- (Android) Bluetooth auto-resume now should always work

## 1.6.0

### Added

- Show text for the OAuth process if yaabsa is not in the Allowed Mobile Redirect URIs list
- (Windows) Add support for media controls
- (Desktop) Add support for skip buttons to seek instead

### Fixed

- (Android) The widget did not sync when the app was in the background and started by auto-resume

## 1.5.2

### Fixed

- (Android) Fixes manifest values being wrong for auto and aaos builds and remove bluethooth requirement for auto-resume feature

## 1.5.1

### Added

- (Android) You can now choose which Bluetooth devices trigger auto-resume
- Reader improvements: tapping is better, and pages no longer turn when you press notes, select or annotate at the sides
- Early, alpha-stage support for WearOS by @soster20

### Fixed

- (Android) Now uses existing progress when not using auto-resume/widget after some time
- (iOS) Downloads should now work after an update
- More options for shake sensitivity
- (iOS) Skip buttons work again. This will also invert bluethooth behaviour. If you have any issues, please report them
- (iOS) CarPlay should now work without needing to unlock your phone. Please test this and report any remaining issues
- Annotations no longer disappear when you move to a new chapter in the reader
- Better performance when not using Android Auto or CarPlay

## 1.5.0

### Added

- Option to download all non started/non finished episodes of a podcast.
- The shelf view now does not have a extra loading indicator.
- (iOS) Now shops fast forward/rewind by default
- (Android) option to auto resume playback when connecting a Bluetooth audio device.

### Fixed

- When playback is paused, but the sleep timer is active, shaking does now not reset the sleep timer anymore.
- Podcasts only allowed one episode to be downloaded at a time.
- Downloaded Playback does now work for multiple episodes of the same podcast.
- Fixed an issue where the reader would not load when a file was sent using compression (Thanks to @Garrett3Nelson for helping).
- Always showing 10 seconds as fast forward/rewind duration.

## 1.4.9

### Added

- TTS controls for speed, language and voice.
- Support for skip buttons in mini player.
- Show download button while loading

### Fixed

- Jumping back to old position on timeouts.
- Now playing widget spanning two rows.
- Navigation elements hid some actions.
- Opening the app from a widget showed a black screen.

## 1.4.8

Stub
