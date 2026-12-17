import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:flutter/widgets.dart';

/// Asks web/index.html how much of the app its iPhone frame covers:
/// `[top, bottom]` in logical pixels, or zeros when no frame is shown.
EdgeInsets deviceFrameInsets() {
  if (!globalContext.has('deviceFrameInsets')) return EdgeInsets.zero;
  final JSArray<JSNumber>? insets =
      globalContext.callMethod<JSArray<JSNumber>?>('deviceFrameInsets'.toJS);
  if (insets == null) return EdgeInsets.zero;
  final List<JSNumber> values = insets.toDart;
  if (values.length < 2) return EdgeInsets.zero;
  return EdgeInsets.only(top: values[0].toDartDouble, bottom: values[1].toDartDouble);
}

/// Tells web/index.html whether the app is dark, so the page around it matches.
void setPageDarkMode(bool dark) {
  if (!globalContext.has('setPageDarkMode')) return;
  globalContext.callMethod<JSAny?>('setPageDarkMode'.toJS, dark.toJS);
}
