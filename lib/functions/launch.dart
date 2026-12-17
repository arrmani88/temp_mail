import 'package:url_launcher/url_launcher.dart';

/// Opens the user's email app with a new message, ready to send.
/// Returns false when no email app could be opened.
Future<bool> openEmailApp({String to = '', required String subject, required String body}) async {
  // Encoded by hand: Uri's queryParameters would turn spaces into "+", which
  // email apps show as-is.
  final Uri uri = Uri(
    scheme: 'mailto',
    path: to,
    query: 'subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}',
  );
  try {
    return await launchUrl(uri);
  } catch (_) {
    return false;
  }
}

/// Opens [uri] outside the app: a web page in a new tab, an email in the email
/// app, a phone number in the phone app. Returns false when nothing opened it.
Future<bool> openLink(Uri uri) async {
  try {
    return await launchUrl(uri);
  } catch (_) {
    return false;
  }
}
