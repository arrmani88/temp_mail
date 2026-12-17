import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mail/constants/app_info.dart';
import 'package:mail/functions/launch.dart';
import 'package:mail/widgets/common_widgets.dart';
import 'package:mail/widgets/info_page.dart';

/// Panel for "Share this app": shows the app's link, with buttons to copy it
/// or send it by email.
void showShareSheet(BuildContext context) {
  final String link = appLink();
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
    showDragHandle: true,
    constraints: const BoxConstraints(maxWidth: 500.0),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20.0))),
    builder: (BuildContext sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('share_title'.tr(), style: infoHeading(sheetContext).copyWith(fontSize: 20.0)),
            const SizedBox(height: 6.0),
            Text('share_text'.tr(), style: infoBody(sheetContext)),
            const SizedBox(height: 15.0),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
              decoration: BoxDecoration(color: Theme.of(sheetContext).colorScheme.surfaceContainerHigh, borderRadius: BorderRadius.circular(13.0)),
              child: SelectableText(link, style: TextStyle(fontSize: 14.0, color: Theme.of(sheetContext).colorScheme.onSurface)),
            ),
            const SizedBox(height: 15.0),
            RoundedButton(onPressed: () => _copyLink(sheetContext, link), title: 'share_copy'.tr(), icon: Icons.link),
            const SizedBox(height: 10.0),
            RoundedButton(onPressed: () => _emailLink(sheetContext, link), title: 'share_email'.tr(), icon: Icons.mail_outline),
          ],
        ),
      ),
    ),
  );
}

Future<void> _copyLink(BuildContext context, String link) async {
  try {
    // Throws on pages that aren't https or localhost, where browsers block it.
    await Clipboard.setData(ClipboardData(text: link));
  } catch (_) {
    if (context.mounted) showInfo(context, 'link_copy_failed'.tr(), isError: true);
    return;
  }
  if (!context.mounted) return;
  showInfo(context, 'link_copied'.tr(), icon: Icons.link);
  Navigator.pop(context);
}

Future<void> _emailLink(BuildContext context, String link) async {
  final bool opened = await openEmailApp(
    subject: 'share_email_subject'.tr(),
    body: 'share_email_body'.tr(namedArgs: {'link': link}),
  );
  if (!context.mounted) return;
  if (opened) {
    Navigator.pop(context);
  } else {
    showInfo(context, 'share_no_email_app'.tr(), isError: true);
  }
}
