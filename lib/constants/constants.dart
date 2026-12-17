import 'package:flutter/widgets.dart';

// Live screen size, read from the layout so it stays correct when the window
// is resized or the device changes (e.g. Chrome's device mode).
double screenWidth(BuildContext context) => MediaQuery.sizeOf(context).width;
double screenHeight(BuildContext context) => MediaQuery.sizeOf(context).height;
