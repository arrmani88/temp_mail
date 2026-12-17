import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mail/theme/app_theme.dart';
import 'package:mail/widgets/marquee.dart';
import 'package:mail/widgets/share_sheet.dart';

class DrawerItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final Widget? trailing;
  const DrawerItem({Key? key, required this.icon, required this.title, required this.onTap, this.trailing}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.onSurfaceVariant;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.0),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
        width: 500.0,
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 20.0),
            Expanded(child: MarqueeWidget(child: Text(title, style: TextStyle(fontSize: 25.0, color: color)))),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class MyDrawer extends StatelessWidget {
  const MyDrawer({Key? key}) : super(key: key);

  /// Closes the menu, then opens one of the menu's screens.
  static void _open(BuildContext context, String route) {
    Navigator.of(context)
      ..pop()
      ..pushNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(left: 100.0, bottom: 5.0, right: 5.0, top: 5.0),
        child: Container(
            decoration: BoxDecoration(
              color: colors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(15.0),
            ),
            width: 400.0,
            child: Stack(
              children: [
                ClipRRect(
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(15.0)),
                    // Toned down on the dark theme, where full strength makes the items above it hard to read.
                    child: Opacity(opacity: dark ? 0.22 : 1.0, child: Image.asset('assets/icons/min_gradient.png'))
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  // Transparent Material so the items' tap ripple shows on the white panel.
                  child: Material(
                    type: MaterialType.transparency,
                    child: ListView(
                      children: [
                        Container(
                          width: 500.0,
                          height: 100.0,
                          child: Row(
                            // mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(width: 30.0),
                              Icon(Icons.menu, color: colors.onSurfaceVariant, size: 35),
                              const SizedBox(width: 20.0),
                              Text('menu'.tr(), style: TextStyle(fontSize: 35.0, color: colors.onSurfaceVariant)),
                            ],
                          ),
                        ),
                        DrawerItem(title: 'faq'.tr(), icon: Icons.help, onTap: () => _open(context, '/faq_route')),
                        DrawerItem(title: 'privacy_policy'.tr(), icon: Icons.privacy_tip_outlined, onTap: () => _open(context, '/privacy_policy_route')),
                        DrawerItem(title: 'feedback'.tr(), icon: Icons.feedback, onTap: () => _open(context, '/feedback_route')),
                        DrawerItem(title: 'share_this_app'.tr(), icon: Icons.share, onTap: () {
                          Navigator.of(context).pop();
                          showShareSheet(context);
                        }),
                        DrawerItem(title: 'about_us'.tr(), icon: Icons.info, onTap: () => _open(context, '/about_route')),
                        DrawerItem(title: 'contact'.tr(), icon: Icons.contact_mail, onTap: () => _open(context, '/contact_route')),
                        Divider(color: colors.outlineVariant, indent: 10.0, endIndent: 10.0, height: 20.0),
                        DrawerItem(
                          title: 'dark_mode'.tr(),
                          icon: dark ? Icons.dark_mode : Icons.dark_mode_outlined,
                          onTap: () => setDarkMode(!dark),
                          trailing: Switch(value: dark, onChanged: setDarkMode, activeThumbColor: Colors.white, activeTrackColor: kTeal),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )),
      ),
    );
  }
}

