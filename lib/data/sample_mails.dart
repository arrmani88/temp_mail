// Sample content shown until the app is connected to a real mail service.
// All senders are fictional and use the reserved `.example` domain.

import 'dart:math';
import 'package:flutter/foundation.dart';

const String kSampleAddress = 'lucky.otter.4821@tempinbox.example';
const String kAddressDomain = 'tempinbox.example';

/// The address currently shown in the app. "Change" replaces it.
final ValueNotifier<String> currentAddress = ValueNotifier<String>(kSampleAddress);

const List<String> _adjectives = [
  'brave', 'calm', 'clever', 'cosy', 'eager', 'gentle', 'happy', 'jolly',
  'lucky', 'mellow', 'nimble', 'quiet', 'rapid', 'shiny', 'sunny', 'witty',
];
const List<String> _animals = [
  'badger', 'beaver', 'falcon', 'fox', 'heron', 'koala', 'lynx', 'otter',
  'owl', 'panda', 'puffin', 'quokka', 'raven', 'seal', 'tiger', 'wombat',
];
final Random _random = Random();

/// A new random address such as "brave.koala.5093@tempinbox.example",
/// always different from the current one.
String generateAddress() {
  String address;
  do {
    final adjective = _adjectives[_random.nextInt(_adjectives.length)];
    final animal = _animals[_random.nextInt(_animals.length)];
    final number = 1000 + _random.nextInt(9000);
    address = '$adjective.$animal.$number@$kAddressDomain';
  } while (address == currentAddress.value);
  return address;
}

class Mail {
  final String senderName;
  final String senderAddress;
  final String subject;
  final String body;
  final int minutesAgo;
  final bool isUnread;

  /// Set for messages that arrive while the app is open (see [checkForNewMail]).
  final DateTime? arrivedAt;

  const Mail({
    required this.senderName,
    required this.senderAddress,
    required this.subject,
    required this.body,
    required this.minutesAgo,
    this.isUnread = false,
    this.arrivedAt,
  });

  DateTime get receivedAt => arrivedAt ?? _loadedAt.subtract(Duration(minutes: minutesAgo));

  /// A copy of this message, delivered right now and unread.
  Mail arrivedNow() => Mail(
        senderName: senderName,
        senderAddress: senderAddress,
        subject: subject,
        body: body,
        minutesAgo: 0,
        isUnread: true,
        arrivedAt: DateTime.now(),
      );

  /// Body text on a single line, for the inbox preview.
  String get preview => body.replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// When the app was opened; sample message times are counted back from it.
final DateTime _loadedAt = DateTime.now();

String _twoDigits(int n) => n.toString().padLeft(2, '0');

/// "13:37"
String formatTime(DateTime t) => '${_twoDigits(t.hour)}:${_twoDigits(t.minute)}';

/// "17/12/2026 13:37"
String formatDateTime(DateTime t) =>
    '${_twoDigits(t.day)}/${_twoDigits(t.month)}/${t.year} ${formatTime(t)}';

const List<Mail> kSampleMails = [
  Mail(
    senderName: 'Nimbus Notes',
    senderAddress: 'no-reply@nimbusnotes.example',
    subject: 'Confirm your email address',
    minutesAgo: 2,
    isUnread: true,
    body: 'Hi there,\n\n'
        'Thanks for signing up for Nimbus Notes! Please confirm your email '
        'address to activate your account:\n\n'
        'https://nimbusnotes.example/verify?token=7Q2X-91KD\n\n'
        'This link expires in 24 hours. If you didn\'t create an account, '
        'you can safely ignore this email.\n\n'
        'The Nimbus Notes team',
  ),
  Mail(
    senderName: 'Trailhead',
    senderAddress: 'security@trailhead.example',
    subject: 'Your sign-in code is 482 917',
    minutesAgo: 6,
    isUnread: true,
    body: 'Hello,\n\n'
        'Use this code to finish signing in to Trailhead:\n\n'
        '482 917\n\n'
        'The code is valid for 10 minutes. Never share it with anyone: '
        'Trailhead staff will never ask you for it.\n\n'
        'If this wasn\'t you, ignore this message. Your account is safe.',
  ),
  Mail(
    senderName: 'Kitebox',
    senderAddress: 'transfers@kitebox.example',
    subject: 'Maya sent you 3 files (128 MB)',
    minutesAgo: 11,
    isUnread: true,
    body: 'Hi,\n\n'
        'Maya Chen sent you 3 files with Kitebox:\n\n'
        '• brand-guidelines.pdf (4.2 MB)\n'
        '• logo-pack.zip (96.1 MB)\n'
        '• launch-video-draft.mp4 (27.7 MB)\n\n'
        'Message from Maya: "Here are the files for Monday\'s review. '
        'Let me know if anything is missing!"\n\n'
        'Download them here:\n'
        'https://kitebox.example/t/9XK2-LQ7M\n\n'
        'The files will be deleted in 7 days.',
  ),
  Mail(
    senderName: 'Palette Studio',
    senderAddress: 'downloads@palettestudio.example',
    subject: 'Your free download is ready',
    minutesAgo: 18,
    body: 'Hi,\n\n'
        'Here is the Spring Color Palette Pack you requested: 24 hand-picked '
        'palettes, ready to use in Figma, Sketch and Adobe apps.\n\n'
        'Download it here:\n'
        'https://palettestudio.example/d/spring-pack\n\n'
        'The link stays active for 7 days. Enjoy!\n\n'
        'Palette Studio',
  ),
  Mail(
    senderName: 'Gather',
    senderAddress: 'events@gather.example',
    subject: 'Your RSVP is confirmed: Indie Night at The Lantern',
    minutesAgo: 25,
    body: 'You\'re on the list!\n\n'
        'Indie Night at The Lantern\n'
        'Friday, 8:00 PM (doors open at 7:30 PM)\n'
        '12 Harbor Street\n\n'
        'Show this code at the entrance:\n'
        'GTH-58213\n\n'
        'Can\'t make it anymore? Please cancel your spot so someone on the '
        'waitlist can go:\n'
        'https://gather.example/rsvp/58213/cancel\n\n'
        'See you there,\n'
        'The Gather team',
  ),
  Mail(
    senderName: 'The Weekly Byte',
    senderAddress: 'hello@weeklybyte.example',
    subject: 'Welcome to The Weekly Byte',
    minutesAgo: 34,
    body: 'Welcome aboard!\n\n'
        'Every Friday you will get one short email with the five tech stories '
        'worth your time, explained in plain language. No spam, no fluff.\n\n'
        'Your first issue arrives this Friday. Until then, you can browse past '
        'issues at weeklybyte.example/archive.\n\n'
        'Not for you? Every email has a one-click unsubscribe link.',
  ),
  Mail(
    senderName: 'Hirewise',
    senderAddress: 'alerts@hirewise.example',
    subject: '3 new jobs match "Junior Flutter Developer"',
    minutesAgo: 41,
    body: 'Hi,\n\n'
        'Here are today\'s new jobs for your search "Junior Flutter Developer":\n\n'
        '1. Junior Flutter Developer at Brightloop (remote, full-time)\n'
        '2. Mobile Developer, Flutter at Fernway Health (hybrid, full-time)\n'
        '3. Flutter Intern at Studio Kumo (on-site, 6 months)\n\n'
        'See all jobs and apply:\n'
        'https://hirewise.example/alerts/flutter-junior\n\n'
        'You get this email because you created a job alert. You can change '
        'or turn off your alerts at any time in your settings.',
  ),
  Mail(
    senderName: 'Forma',
    senderAddress: 'support@forma.example',
    subject: 'Reset your password',
    minutesAgo: 47,
    body: 'Hi,\n\n'
        'We received a request to reset the password of the Forma account '
        'linked to this address.\n\n'
        'Choose a new password here:\n'
        'https://forma.example/reset?code=K8M2-PL4Q\n\n'
        'This link expires in 30 minutes. If you didn\'t ask for a reset, '
        'no action is needed: your current password still works.',
  ),
  Mail(
    senderName: 'Cloudline',
    senderAddress: 'billing@cloudline.example',
    subject: 'Your 14-day free trial has started',
    minutesAgo: 58,
    body: 'Hi,\n\n'
        'Your Cloudline free trial is now active. For the next 14 days you '
        'have full access to 100 GB of storage, file sharing and automatic '
        'backups.\n\n'
        'No payment details are needed during the trial, and we will remind '
        'you 3 days before it ends.\n\n'
        'Get started: https://cloudline.example/start\n\n'
        'Happy uploading,\n'
        'The Cloudline team',
  ),
  Mail(
    senderName: 'Mosswood Goods',
    senderAddress: 'hello@mosswood.example',
    subject: 'Here is your 10% welcome code',
    minutesAgo: 72,
    body: 'Welcome to Mosswood Goods!\n\n'
        'Thanks for joining our list. As promised, here is 10% off your '
        'first order:\n\n'
        'HELLO10\n\n'
        'Enter the code at checkout. It works on everything in the shop, '
        'including the new winter collection, and stays valid for 30 days.\n\n'
        'Shop now: https://mosswood.example/shop\n\n'
        'Warmly,\n'
        'The Mosswood team',
  ),
  Mail(
    senderName: 'DevForum',
    senderAddress: 'notifications@devforum.example',
    subject: 'New reply to "Flutter web build shows a blank page"',
    minutesAgo: 95,
    body: 'Hi lucky_otter,\n\n'
        'sam_k replied to your question "Flutter web build shows a blank page":\n\n'
        '"This usually happens when the old index.html template is still in '
        'the web folder. Back it up, delete it and run '
        'flutter create --platforms=web . to generate a new one. '
        'That fixed it for me."\n\n'
        'Read the full thread:\n'
        'https://devforum.example/t/48213\n\n'
        'You are receiving this because you are watching this thread.',
  ),
  Mail(
    senderName: 'Lingo Leap',
    senderAddress: 'learn@lingoleap.example',
    subject: 'Lesson 1: Saying hello in Spanish',
    minutesAgo: 128,
    body: '¡Hola!\n\n'
        'Welcome to day 1 of your free 7-day Spanish course. Today\'s lesson '
        'takes 5 minutes.\n\n'
        'Today\'s words:\n'
        '• Hola: hello\n'
        '• Buenos días: good morning\n'
        '• ¿Qué tal?: how are you?\n'
        '• Gracias: thank you\n'
        '• Hasta luego: see you later\n\n'
        'Your challenge: use two of these words today, even if it\'s just '
        'with yourself in the mirror.\n\n'
        'Start the audio lesson:\n'
        'https://lingoleap.example/spanish/day-1\n\n'
        'Lesson 2 arrives tomorrow at the same time.\n\n'
        '¡Hasta mañana!\n'
        'The Lingo Leap team',
  ),
  Mail(
    senderName: 'Orbit',
    senderAddress: 'beta@orbit.example',
    subject: 'You\'re in: welcome to the Orbit beta',
    minutesAgo: 160,
    body: 'Good news!\n\n'
        'A spot opened up and you now have access to the Orbit beta.\n\n'
        'To get started:\n'
        '1. Download the beta app: https://orbit.example/beta\n'
        '2. Sign in with this email address\n'
        '3. Enter your invite code: ORB-7Q4M\n\n'
        'The beta is still rough around the edges, so we would love your '
        'feedback. Use "Send feedback" in the app menu to tell us what works '
        'and what doesn\'t.\n\n'
        'Thanks for helping us build Orbit!',
  ),
  Mail(
    senderName: 'Brightpath Academy',
    senderAddress: 'webinars@brightpath.example',
    subject: 'Your link for "Design Systems 101" (tomorrow, 6 PM)',
    minutesAgo: 205,
    body: 'Hi,\n\n'
        'You\'re registered for our free live webinar:\n\n'
        'Design Systems 101: building a UI kit that scales\n'
        'Tomorrow, 6:00 PM (your local time)\n'
        'Duration: 45 minutes + Q&A\n\n'
        'Join here:\n'
        'https://brightpath.example/live/ds101\n\n'
        'Can\'t attend live? Everyone who registers gets the recording the '
        'next day.\n\n'
        'See you tomorrow,\n'
        'Brightpath Academy',
  ),
];

/// The inbox as currently shown. Refresh adds new messages at the top.
final ValueNotifier<List<Mail>> inboxMails = ValueNotifier<List<Mail>>(List<Mail>.of(kSampleMails));

int _nextIncoming = 0;

/// Simulates checking the server: after a short delay, delivers the next
/// pending sample message (or returns null when there is nothing new).
Future<Mail?> checkForNewMail() async {
  await Future<void>.delayed(const Duration(milliseconds: 900));
  if (_nextIncoming >= _incomingMails.length) return null;
  final Mail mail = _incomingMails[_nextIncoming++].arrivedNow();
  inboxMails.value = [mail, ...inboxMails.value];
  return mail;
}

/// Messages delivered one by one when the user taps Refresh.
const List<Mail> _incomingMails = [
  Mail(
    senderName: 'Snapfolio',
    senderAddress: 'no-reply@snapfolio.example',
    subject: 'Your verification code: 731 604',
    minutesAgo: 0,
    body: 'Hi,\n\n'
        'Here is your Snapfolio verification code:\n\n'
        '731 604\n\n'
        'Enter it in the app to confirm your email address. The code expires '
        'in 15 minutes.\n\n'
        'Didn\'t request this? Someone may have typed your address by mistake. '
        'You can ignore this email.',
  ),
  Mail(
    senderName: 'Tablebook',
    senderAddress: 'bookings@tablebook.example',
    subject: 'Table for 2 confirmed: Saturday at 8:00 PM',
    minutesAgo: 0,
    body: 'Your table is booked!\n\n'
        'Restaurant: Olive & Thyme\n'
        'Date: Saturday, 8:00 PM\n'
        'Guests: 2\n'
        'Booking reference: TB-30417\n\n'
        'Need to change or cancel? You can do it for free up to 2 hours '
        'before your booking:\n'
        'https://tablebook.example/b/TB-30417\n\n'
        'Enjoy your meal!\n'
        'Tablebook',
  ),
  Mail(
    senderName: 'Quillpad',
    senderAddress: 'welcome@quillpad.example',
    subject: 'Welcome to Quillpad: 3 tips to get started',
    minutesAgo: 0,
    body: 'Welcome to Quillpad!\n\n'
        'Here are three tips to get the most out of it:\n\n'
        '1. Press / anywhere to insert headings, lists and checkboxes.\n'
        '2. Drag notes onto each other to create folders.\n'
        '3. Turn on offline mode in Settings to write without a connection.\n\n'
        'Open your first note:\n'
        'https://quillpad.example/start\n\n'
        'Happy writing,\n'
        'The Quillpad team',
  ),
  Mail(
    senderName: 'PollPal',
    senderAddress: 'rewards@pollpal.example',
    subject: 'Thanks for your answers! Here is your reward',
    minutesAgo: 0,
    body: 'Thank you for completing our 5-minute survey about streaming '
        'habits.\n\n'
        'As promised, here is your \$5 gift code:\n\n'
        'PP5-RW82-KD41\n\n'
        'Redeem it at https://pollpal.example/redeem before the end of the '
        'month.\n\n'
        'We may invite you to more surveys in the future. You can opt out at '
        'any time from your profile.',
  ),
];
