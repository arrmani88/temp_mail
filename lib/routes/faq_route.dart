import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mail/widgets/info_page.dart';

/// Frequently asked questions; each answer opens under its question.
class FaqRoute extends StatelessWidget {
  const FaqRoute({Key? key}) : super(key: key);

  /// Questions are the translation keys faq_q1…faq_qN, answers faq_a1…faq_aN.
  static const int questionCount = 6;

  @override
  Widget build(BuildContext context) {
    return InfoPage(
      title: 'faq'.tr(),
      children: [
        for (int i = 1; i <= questionCount; i++)
          InfoCard(
            padding: EdgeInsets.zero,
            child: ExpansionTile(
              shape: const Border(),
              collapsedShape: const Border(),
              tilePadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4.0),
              childrenPadding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 20.0),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              iconColor: Theme.of(context).primaryColor,
              collapsedIconColor: Theme.of(context).colorScheme.onSurfaceVariant,
              title: Text('faq_q$i'.tr(), style: infoHeading(context)),
              children: [Text('faq_a$i'.tr(), style: infoBody(context))],
            ),
          ),
      ],
    );
  }
}
