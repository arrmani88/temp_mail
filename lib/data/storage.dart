import 'package:shared_preferences/shared_preferences.dart';

/// Settings and state kept between visits. In a browser this is the site's
/// localStorage, so a reload picks up where the visitor left off.
late SharedPreferences storage;

/// Loads [storage]; main() awaits this before the app starts.
Future<void> initStorage() async {
  storage = await SharedPreferences.getInstance();
}

// Keys. web/index.html also reads kThemeModeKey (as "flutter.theme_mode")
// to paint the loading screen in the right theme before the app starts.
const String kAddressKey = 'address';
const String kAddressExpiresKey = 'address_expires';
const String kInboxStartedKey = 'inbox_started';
const String kReadMailsKey = 'read_mails';
const String kArrivedMailsKey = 'arrived_mails';
const String kSeenGetStartedKey = 'seen_get_started';
const String kThemeModeKey = 'theme_mode';
