import 'package:flutter/widgets.dart';

import 'device_frame_stub.dart'
    if (dart.library.js_interop) 'device_frame_web.dart' as platform;

/// On a computer, web/index.html shows the app inside an iPhone frame whose
/// status bar (top) and home indicator (bottom) are drawn over the app.
///
/// Flutter web reports no safe-area padding for an app shown inside a page
/// element, so this adds the frame's to [MediaQuery], the way a real iPhone
/// reports them. Every [SafeArea] then keeps its content clear of the status
/// bar and home indicator, while backgrounds still reach the screen's edges.
///
/// Outside the frame (on phones, in small windows, and in the Android and iOS
/// apps) [child] is returned unchanged.
Widget applyDeviceFrameInsets(BuildContext context, Widget? child) {
  final Widget app = child ?? const SizedBox.shrink();
  final EdgeInsets insets = platform.deviceFrameInsets();
  if (insets == EdgeInsets.zero) return app;
  return MediaQuery(
    data: MediaQuery.of(context).copyWith(padding: insets, viewPadding: insets),
    child: app,
  );
}
