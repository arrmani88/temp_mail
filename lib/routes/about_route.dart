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
              const Text('TempEmail', style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.black87)),
              Text('about_version'.tr(namedArgs: {'version': kAppVersion}), style: kInfoBody.copyWith(color: Colors.grey)),
              const SizedBox(height: 15.0),
              Text('get_started_title'.tr(), textAlign: TextAlign.center, style: kInfoHeading),
              const SizedBox(height: 8.0),
              Text('get_started_text'.tr(), textAlign: TextAlign.center, style: kInfoBody),
            ],
          ),
        ),
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('about_mission'.tr(), style: kInfoBody),
              const SizedBox(height: 8.0),
              for (final MapEntry<String, IconData> feature in features.entries)
                Padding(
                  padding: const EdgeInsets.only(top: 12.0),
                  child: Row(
                    children: [
                      Icon(feature.value, color: primary, size: 22.0),
                      const SizedBox(width: 12.0),
                      Expanded(child: Text(feature.key.tr(), style: kInfoBody.copyWith(color: Colors.black87))),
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
              Expanded(child: SelectableText('about_contact'.tr(namedArgs: {'email': kContactEmail}), style: kInfoBody)),
            ],
          ),
        ),
      ],
    );
  }
}
