import 'package:flutter/material.dart';

import 'device_frame_stub.dart'
    if (dart.library.js_interop) 'device_frame_web.dart' as platform;

/// MaterialApp.builder for the web page around the app (web/index.html).
///
/// On a computer, the page shows the app inside an iPhone frame whose status
/// bar (top) and home indicator (bottom) are drawn over the app. Flutter web
/// reports no safe-area padding for an app shown inside a page element, so
/// this adds the frame's to [MediaQuery], the way a real iPhone reports them.
/// Every [SafeArea] then keeps its content clear of the status bar and home
/// indicator, while backgrounds still reach the screen's edges.
///
/// It also tells the page whether the app is in dark mode, so the page
/// background, the loading screen and the status bar match.
///
/// Outside the frame (on phones, in small windows, and in the Android and iOS
/// apps) [child] is returned unchanged.
Widget deviceFrameBuilder(BuildContext context, Widget? child) {
  platform.setPageDarkMode(Theme.of(context).brightness == Brightness.dark);
  final Widget app = child ?? const SizedBox.shrink();
  final EdgeInsets insets = platform.deviceFrameInsets();
  if (insets == EdgeInsets.zero) return app;
  return MediaQuery(
    data: MediaQuery.of(context).copyWith(padding: insets, viewPadding: insets),
    child: app,
  );
}
