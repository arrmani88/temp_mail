import 'package:flutter/foundation.dart';

/// Shown on the About screen. Keep in step with `version` in pubspec.yaml.
const String kAppVersion = '1.0.0';

/// Where feedback and privacy questions go. Shown on the Feedback, Privacy
/// policy and About screens.
const String kContactEmail = kDeveloperEmail;

/// Shared by "Share this app" when the app isn't running in a browser.
const String kAppWebsite = 'https://tempinbox.example';

/// The link "Share this app" offers: in a browser, the page the app is running
/// on (without the screen it is showing), so it is right wherever it's hosted.
String appLink() {
  if (!kIsWeb) return kAppWebsite;
  final Uri page = Uri.base;
  return Uri(
    scheme: page.scheme,
    host: page.host,
    port: page.hasPort ? page.port : null,
    path: page.path,
  ).toString();
}

/// The developer, shown on the Contact screen.
const String kDeveloperName = 'Anas El Boudali';
const String kDeveloperEmail = 'hire.anas@elboudali.dev';
const String kDeveloperPhone = '+212 6 6464 6125';
const String kDeveloperLinkedIn = 'https://www.linkedin.com/in/arrmani88/';
const String kDeveloperGitHub = 'https://github.com/arrmani88';
const String kDeveloperStackOverflow = 'https://stackoverflow.com/users/arrmani88';
