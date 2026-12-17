import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mail/constants/app_info.dart';
import 'package:mail/widgets/info_page.dart';

class PrivacyPolicyRoute extends StatelessWidget {
  const PrivacyPolicyRoute({Key? key}) : super(key: key);

  /// Each section is the translation keys privacy_<name>_title and privacy_<name>_text.
  static const List<String> sections = ['received', 'device', 'not', 'sensitive', 'changes', 'contact'];

  @override
  Widget build(BuildContext context) {
    return InfoPage(
      title: 'privacy_policy'.tr(),
      children: [
        Text('privacy_updated'.tr(), style: infoBody(context).copyWith(color: Theme.of(context).colorScheme.outline)),
        const SizedBox(height: 15.0),
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('privacy_intro'.tr(), style: infoBody(context)),
              for (final String section in sections) ...[
                const SizedBox(height: 20.0),
                Text('privacy_${section}_title'.tr(), style: infoHeading(context)),
                const SizedBox(height: 6.0),
                SelectableText('privacy_${section}_text'.tr(namedArgs: {'email': kContactEmail}), style: infoBody(context)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
