import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mail/constants/app_info.dart';
import 'package:mail/functions/launch.dart';
import 'package:mail/widgets/common_widgets.dart';
import 'package:mail/widgets/info_page.dart';

/// Who made the app, and how to reach them.
class ContactRoute extends StatelessWidget {
  const ContactRoute({Key? key}) : super(key: key);

  /// "https://www.github.com/name/" -> "github.com/name"
  static String _shortUrl(String url) =>
      url.replaceFirst(RegExp(r'^https?://(www\.)?'), '').replaceFirst(RegExp(r'/$'), '');

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).primaryColor;
    final List<_ContactLink> links = [
      _ContactLink(
        icon: Icon(Icons.mail_outline, color: primary, size: 22.0),
        color: primary,
        label: 'contact_email'.tr(),
        value: kDeveloperEmail,
        uri: Uri(scheme: 'mailto', path: kDeveloperEmail),
      ),
      _ContactLink(
        icon: Icon(Icons.phone_outlined, color: primary, size: 22.0),
        color: primary,
        label: 'contact_phone'.tr(),
        value: kDeveloperPhone,
        uri: Uri(scheme: 'tel', path: kDeveloperPhone.replaceAll(' ', '')),
      ),
      _ContactLink(
        icon: const FaIcon(FontAwesomeIcons.linkedin, color: Color(0xff0A66C2), size: 22.0),
        color: const Color(0xff0A66C2),
        label: 'LinkedIn',
        value: _shortUrl(kDeveloperLinkedIn),
        uri: Uri.parse(kDeveloperLinkedIn),
      ),
      _ContactLink(
        icon: const FaIcon(FontAwesomeIcons.github, color: Color(0xff181717), size: 22.0),
        color: const Color(0xff181717),
        label: 'GitHub',
        value: _shortUrl(kDeveloperGitHub),
        uri: Uri.parse(kDeveloperGitHub),
      ),
      _ContactLink(
        icon: const FaIcon(FontAwesomeIcons.stackOverflow, color: Color(0xffF48024), size: 22.0),
        color: const Color(0xffF48024),
        label: 'Stack Overflow',
        value: _shortUrl(kDeveloperStackOverflow),
        uri: Uri.parse(kDeveloperStackOverflow),
      ),
    ];

    return InfoPage(
      title: 'contact'.tr(),
      children: [
        InfoCard(
          child: Column(
            children: [
              CircleAvatar(
                radius: 52.0,
                backgroundColor: primary.withValues(alpha: 0.2),
                backgroundImage: const AssetImage('assets/images/anas_avatar.jpg'),
              ),
              const SizedBox(height: 12.0),
              Text('contact_made_by'.tr(), style: kInfoBody.copyWith(color: Colors.grey)),
              const Text(kDeveloperName, style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.black87)),
              const SizedBox(height: 12.0),
              Text(
                'contact_intro'.tr(),
                textAlign: TextAlign.center,
                style: kInfoBody,
              ),
            ],
          ),
        ),
        InfoCard(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            children: [
              for (int i = 0; i < links.length; i++) ...[
                if (i > 0) const Divider(height: 1.0, indent: 76.0, endIndent: 20.0, color: Color(0xffEEEEEE)),
                links[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// One way to get in touch: tapping it opens the email app, the phone app or
/// the profile page.
class _ContactLink extends StatelessWidget {
  final Widget icon;
  final Color color;
  final String label;
  final String value;
  final Uri uri;
  const _ContactLink({required this.icon, required this.color, required this.label, required this.value, required this.uri});

  Future<void> _open(BuildContext context) async {
    final bool opened = await openLink(uri);
    if (!opened && context.mounted) {
      showInfo(context, 'contact_open_failed'.tr(), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () => _open(context),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 2.0),
      leading: Container(
        width: 40.0,
        height: 40.0,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12.0)),
        child: icon,
      ),
      title: Text(label, style: const TextStyle(fontSize: 12.0, color: Colors.grey)),
      subtitle: Text(value, style: const TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.black87)),
      trailing: const Icon(Icons.open_in_new, size: 18.0, color: Colors.grey),
    );
  }
}
