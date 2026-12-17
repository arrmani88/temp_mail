import 'package:flutter/widgets.dart';

/// The Android and iOS apps run on real phones, so there is no frame.
EdgeInsets deviceFrameInsets() => EdgeInsets.zero;

/// Nothing to match outside the browser.
void setPageDarkMode(bool dark) {}
