import 'dart:async';

import 'package:flutter/widgets.dart';

/// Downloads and decodes the given asset images into Flutter's image cache,
/// so the widgets that show them can paint them in their very first frame.
/// Never waits longer than [timeout]; images that fail are skipped.
Future<void> precacheAssetImages(List<String> paths, {Duration timeout = const Duration(seconds: 5)}) {
  return Future.wait(paths.map(_precacheAsset)).timeout(timeout, onTimeout: () => <void>[]);
}

Future<void> _precacheAsset(String path) {
  final Completer<void> done = Completer<void>();
  final ImageStream stream = AssetImage(path).resolve(ImageConfiguration.empty);
  late final ImageStreamListener listener;
  void finish() {
    if (!done.isCompleted) done.complete();
    stream.removeListener(listener);
  }
  listener = ImageStreamListener((_, __) => finish(), onError: (_, __) => finish());
  stream.addListener(listener);
  return done.future;
}
