import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:mail/data/sample_mails.dart';
import 'package:mail/data/storage.dart';

/// The visitor's address and inbox. Everything here is saved in [storage], so
/// a reload keeps the same address, the same messages and what has been read.

/// How long an address works before a new one replaces it.
const Duration kAddressLifetime = Duration(hours: 24);

const String kAddressDomain = 'tempinbox.example';

/// The address a first-time visitor gets.
const String kFirstAddress = 'otter42@$kAddressDomain';

/// The address currently shown in the app.
final ValueNotifier<String> currentAddress = ValueNotifier<String>(kFirstAddress);

/// When [currentAddress] stops working.
final ValueNotifier<DateTime> addressExpiresAt = ValueNotifier<DateTime>(DateTime.now().add(kAddressLifetime));

/// Messages in the inbox, newest first.
final ValueNotifier<List<Mail>> inboxMails = ValueNotifier<List<Mail>>(const []);

/// How many messages in [mails] haven't been opened yet.
int unreadCount(List<Mail> mails) => mails.where((Mail mail) => mail.isUnread).length;

/// When the visitor first opened the app; sample message times count back from it.
late DateTime _inboxStarted;

/// Messages the visitor has opened, by [Mail.id].
Set<String> _readIds = <String>{};

/// Messages delivered by Refresh: [Mail.id] -> arrival time in milliseconds.
Map<String, int> _arrived = <String, int>{};

/// Restores the address and inbox from the last visit. Called once in main().
void loadMailbox() {
  final DateTime now = DateTime.now();

  final String? address = storage.getString(kAddressKey);
  final int? expires = storage.getInt(kAddressExpiresKey);
  if (address == null || expires == null) {
    _setAddress(kFirstAddress, now);
  } else if (now.isBefore(DateTime.fromMillisecondsSinceEpoch(expires))) {
    currentAddress.value = address;
    addressExpiresAt.value = DateTime.fromMillisecondsSinceEpoch(expires);
  } else {
    // Expired while the visitor was away.
    currentAddress.value = address;
    changeAddress();
  }

  final int? started = storage.getInt(kInboxStartedKey);
  _inboxStarted = started == null ? now : DateTime.fromMillisecondsSinceEpoch(started);
  if (started == null) storage.setInt(kInboxStartedKey, now.millisecondsSinceEpoch);

  _readIds = (storage.getStringList(kReadMailsKey) ?? const <String>[]).toSet();
  try {
    _arrived = Map<String, int>.from(jsonDecode(storage.getString(kArrivedMailsKey) ?? '{}') as Map);
  } catch (_) {
    _arrived = <String, int>{};
  }

  final List<Mail> arrived = [
    for (final Mail mail in kIncomingMails)
      if (_arrived.containsKey(mail.id))
        mail.copyWith(arrivedAt: DateTime.fromMillisecondsSinceEpoch(_arrived[mail.id]!), isUnread: true),
  ]..sort((Mail a, Mail b) => b.receivedAt.compareTo(a.receivedAt));
  final List<Mail> samples = [
    for (final Mail mail in kSampleMails)
      mail.copyWith(arrivedAt: _inboxStarted.subtract(Duration(minutes: mail.minutesAgo))),
  ];
  inboxMails.value = [
    for (final Mail mail in [...arrived, ...samples])
      _readIds.contains(mail.id) ? mail.copyWith(isUnread: false) : mail,
  ];
}

/// Replaces the address with a new random one that works for [kAddressLifetime].
void changeAddress() => _setAddress(generateAddress(), DateTime.now());

void _setAddress(String address, DateTime createdAt) {
  final DateTime expires = createdAt.add(kAddressLifetime);
  currentAddress.value = address;
  addressExpiresAt.value = expires;
  storage.setString(kAddressKey, address);
  storage.setInt(kAddressExpiresKey, expires.millisecondsSinceEpoch);
}

/// Marks [mail] as opened, which takes it out of the unread count.
void markAsRead(Mail mail) {
  if (!_readIds.add(mail.id)) return;
  storage.setStringList(kReadMailsKey, _readIds.toList());
  inboxMails.value = [
    for (final Mail m in inboxMails.value) m.id == mail.id ? m.copyWith(isUnread: false) : m,
  ];
}

/// Simulates checking the server: after a short wait, delivers the next of
/// [kIncomingMails] to the top of the inbox, or returns null once all arrived.
Future<Mail?> checkForNewMail() async {
  await Future<void>.delayed(const Duration(milliseconds: 900));
  final Iterable<Mail> waiting = kIncomingMails.where((Mail mail) => !_arrived.containsKey(mail.id));
  if (waiting.isEmpty) return null;
  final DateTime now = DateTime.now();
  final Mail mail = waiting.first.copyWith(arrivedAt: now, isUnread: true);
  _arrived[mail.id] = now.millisecondsSinceEpoch;
  storage.setString(kArrivedMailsKey, jsonEncode(_arrived));
  inboxMails.value = [mail, ...inboxMails.value];
  return mail;
}

const List<String> _words = [
  'badger', 'beaver', 'breeze', 'cedar', 'cloud', 'comet', 'coral', 'echo',
  'ember', 'falcon', 'fox', 'frost', 'heron', 'koala', 'lynx', 'maple',
  'meadow', 'nova', 'orbit', 'otter', 'owl', 'panda', 'pebble', 'pixel',
  'puffin', 'quokka', 'raven', 'river', 'seal', 'storm', 'tiger', 'wombat',
];
final Random _random = Random();

/// A new random address: one word and a two-digit number, such as
/// "koala57@tempinbox.example", always different from the current one.
String generateAddress() {
  String address;
  do {
    final String word = _words[_random.nextInt(_words.length)];
    final int number = 10 + _random.nextInt(90);
    address = '$word$number@$kAddressDomain';
  } while (address == currentAddress.value);
  return address;
}
