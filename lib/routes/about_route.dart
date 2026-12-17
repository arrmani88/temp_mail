import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mail/constants/app_info.dart';
import 'package:mail/widgets/info_page.dart';

class AboutRoute extends StatelessWidget {
  const AboutRoute({Key? key}) : super(key: key);

  static const Map<String, IconData> features = {
    'about_feature_instant': Icons.bolt,
    'about_feature_no_signup': Icons.person_off_outlined,
    'about_feature_auto_delete': Icons.auto_delete_outlined,
    'about_feature_languages': Icons.translate,
  };

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).primaryColor;
    return InfoPage(
      title: 'about_us'.tr(),
      children: [
        InfoCard(
          child: Column(
            children: [
              Image.asset('assets/images/temp-mail-alpha.png', width: 96.0, height: 96.0),
              const SizedBox(height: 10.0),
              Text('TempEmail', style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface)),
              Text('about_version'.tr(namedArgs: {'version': kAppVersion}), style: infoBody(context).copyWith(color: Theme.of(context).colorScheme.outline)),
              const SizedBox(height: 15.0),
              Text('get_started_title'.tr(), textAlign: TextAlign.center, style: infoHeading(context)),
              const SizedBox(height: 8.0),
              Text('get_started_text'.tr(), textAlign: TextAlign.center, style: infoBody(context)),
            ],
          ),
        ),
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('about_mission'.tr(), style: infoBody(context)),
              const SizedBox(height: 8.0),
              for (final MapEntry<String, IconData> feature in features.entries)
                Padding(
                  padding: const EdgeInsets.only(top: 12.0),
                  child: Row(
                    children: [
                      Icon(feature.value, color: primary, size: 22.0),
                      const SizedBox(width: 12.0),
                      Expanded(child: Text(feature.key.tr(), style: infoBody(context).copyWith(color: Theme.of(context).colorScheme.onSurface))),
                    ],
                  ),
                ),
            ],
          ),
        ),
        InfoCard(
          child: Row(
            children: [
              Icon(Icons.mail_outline, color: primary),
              const SizedBox(width: 12.0),
              Expanded(child: SelectableText('about_contact'.tr(namedArgs: {'email': kContactEmail}), style: infoBody(context))),
            ],
          ),
        ),
      ],
    );
  }
}
