Southsea Cinema

A Flutter app for browsing films at Southsea Cinema and arts centre, booking tickets and keeping a list of past bookings.

Features
Film list loaded from a JSON asset (assets/data/movies.json).
Film page with a ticket quantity dropdown and an "Add to order" button.
Basket that lists tickets, shows the total and lets you remove films.
Checkout that saves a numbered booking and shows the booking number.
Past bookings listed below the basket, with a message when there are none.
Light and dark mode switch in My Settings, remembered between launches.
Navigation drawer with Home, My Basket and My Settings.
Screenshots

assets/images/movie_listing.jpg

assets/images/basket_screen.jpg

Supported platforms

The app has been run in Chrome (web). Bookings are saved in a SQLite database on macOS, Android and iOS. On the web they are kept in memory for the current session only, so they are lost when the page is refreshed.

Getting started

Install the Flutter SDK, then from the project folder:

bash
flutter pub get
flutter run -d chrome
Running the tests

These tests need no device:

bash
flutter test

Checking that bookings survive closing and reopening the app needs a device that supports SQLite, such as an emulator, and is done by hand.

Project structure
lib/models/ - data classes such as Movies, CartItem and OrderRecord.
lib/repositories/ - film loading and the in-memory basket.
lib/database/ - the SQLite helper that saves bookings.
lib/views/ - the app's pages.
lib/widgets/ - reusable parts such as MovieCard and PrimaryButton.
test/ - tests, laid out like lib/.