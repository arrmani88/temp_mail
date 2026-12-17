import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mail/constants/constants.dart';
import 'package:mail/widgets/common_widgets.dart';

import 'package:mail/theme/app_theme.dart';

/// Section heading inside the menu screens' cards.
TextStyle infoHeading(BuildContext context) =>
    TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface);

/// Paragraph text inside the menu screens' cards.
TextStyle infoBody(BuildContext context) =>
    TextStyle(fontSize: 14.0, height: 1.5, color: Theme.of(context).colorScheme.onSurfaceVariant);

/// Layout shared by the screens opened from the menu: the corner circles, a
/// Back button that stays put, and a title with scrolling content below it.
class InfoPage extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const InfoPage({Key? key, required this.title, required this.children}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset('assets/icons/min_corner_circles.png', width: screenWidth(context) * 0.5, fit: BoxFit.fitWidth),
          SafeArea(
            child: Center(
              child: SizedBox(
                width: 500.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: SmallButton(
                        onPressed: () => Navigator.pop(context),
                        title: 'back'.tr(),
                        icon: Icons.arrow_left_rounded,
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(15.0, 5.0, 15.0, 15.0),
                        children: [
                          Text(title, style: TextStyle(fontSize: 26.0, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface)),
                          const SizedBox(height: 15.0),
                          ...children,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Rounded card, styled like the message card on the read screen.
class InfoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  const InfoCard({Key? key, required this.child, this.padding = const EdgeInsets.all(20.0)}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(20.0);
    return Container(
      margin: const EdgeInsets.only(bottom: 15.0),
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: cardShadow(context),
      ),
      // A Material, so taps inside the card show their ripple.
      child: Material(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
