import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mail/constants/app_info.dart';
import 'package:mail/functions/launch.dart';
import 'package:mail/widgets/common_widgets.dart';
import 'package:mail/widgets/info_page.dart';

/// Feedback form. Send opens the user's email app with the message addressed
/// to [kContactEmail], so it needs no server.
class FeedbackRoute extends StatefulWidget {
  const FeedbackRoute({Key? key}) : super(key: key);

  @override
  State<FeedbackRoute> createState() => _FeedbackRouteState();
}

class _FeedbackRouteState extends State<FeedbackRoute> {
  /// Translation keys feedback_type_<name>.
  static const List<String> types = ['idea', 'problem', 'other'];

  final TextEditingController _message = TextEditingController();
  String _type = types.first;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final String message = _message.text.trim();
    if (message.isEmpty) {
      showInfo(context, 'feedback_empty'.tr(), isError: true, icon: Icons.edit_outlined);
      return;
    }
    final bool opened = await openEmailApp(
      to: kContactEmail,
      subject: 'feedback_subject'.tr(namedArgs: {'type': 'feedback_type_$_type'.tr()}),
      body: message,
    );
    if (!mounted) return;
    if (opened) {
      showInfo(context, 'feedback_opening'.tr(), icon: Icons.mail_outline);
    } else {
      showInfo(context, 'feedback_no_email_app'.tr(namedArgs: {'email': kContactEmail}), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).primaryColor;
    final OutlineInputBorder border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(13.0),
      borderSide: BorderSide.none,
    );
    return InfoPage(
      title: 'feedback'.tr(),
      children: [
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('feedback_intro'.tr(), style: infoBody(context)),
              const SizedBox(height: 20.0),
              Text('feedback_type'.tr(), style: infoHeading(context)),
              const SizedBox(height: 10.0),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  for (final String type in types)
                    ChoiceChip(
                      label: Text('feedback_type_$type'.tr()),
                      selected: _type == type,
                      showCheckmark: false,
                      selectedColor: primary.withValues(alpha: 0.25),
                      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
                      side: BorderSide(color: _type == type ? primary : Theme.of(context).colorScheme.outlineVariant),
                      labelStyle: TextStyle(color: _type == type ? Theme.of(context).colorScheme.onSurface : Theme.of(context).colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500),
                      onSelected: (_) => setState(() => _type = type),
                    ),
                ],
              ),
              const SizedBox(height: 20.0),
              TextField(
                controller: _message,
                minLines: 5,
                maxLines: 10,
                textCapitalization: TextCapitalization.sentences,
                cursorColor: primary,
                style: TextStyle(fontSize: 14.0, color: Theme.of(context).colorScheme.onSurface),
                decoration: InputDecoration(
                  hintText: 'feedback_hint'.tr(),
                  hintStyle: TextStyle(color: Theme.of(context).colorScheme.outline),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surfaceContainerHigh,
                  border: border,
                  enabledBorder: border,
                  focusedBorder: border.copyWith(borderSide: BorderSide(color: primary, width: 1.5)),
                ),
              ),
              const SizedBox(height: 15.0),
              SizedBox(
                width: double.infinity,
                child: RoundedButton(onPressed: _send, title: 'feedback_send'.tr(), icon: Icons.send_rounded),
              ),
              const SizedBox(height: 10.0),
              Text(
                'feedback_note'.tr(namedArgs: {'email': kContactEmail}),
                style: infoBody(context).copyWith(fontSize: 12.0, color: Theme.of(context).colorScheme.outline),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
