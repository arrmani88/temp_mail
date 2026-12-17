import 'package:flutter/material.dart';
import 'package:mail/constants/constants.dart';
import 'package:mail/data/mailbox.dart';
import 'package:mail/data/sample_mails.dart';
import 'package:mail/theme/app_theme.dart';
import 'package:mail/widgets/common_widgets.dart';
import 'package:mail/widgets/languages_widget.dart';
import 'package:mail/globals/globals.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail/bloc/languages_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

class InboxRoute extends StatefulWidget {
  InboxRoute({Key? key}) : super(key: key);
  @override State<InboxRoute> createState() => _InboxRouteState();
}
class _InboxRouteState extends State<InboxRoute> {
  bool _refreshing = false;

  Future<void> _refresh() async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    final Mail? mail = await checkForNewMail();
    if (!mounted) return;
    setState(() => _refreshing = false);
    if (mail == null) {
      showInfo(context, 'no_new_messages'.tr(), icon: Icons.inbox);
    } else {
      showInfo(context, 'new_message'.tr(), icon: Icons.mark_email_unread);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/icons/min_corner_circles.png', width: screenWidth(context) * 0.5, fit: BoxFit.fitWidth),
        SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15.0),
              child: Center(
                child: SizedBox(
                  width: 530.0,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: IconButton(
                              onPressed: () {
                                isLanguagesTabOpened = true;
                                setState(() {});
                              },
                              icon: BlocBuilder<LanguagesBloc, languages?>(
                                builder: (context, state) {
                                  return Image.asset(getFlagIconByState(confirmedLanguage), width: 45.0, height: 45.0);
                                },
                              ),
                              iconSize: 45.0,
                              padding: const EdgeInsets.all(0.0),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: ValueListenableBuilder<List<Mail>>(
                                valueListenable: inboxMails,
                                builder: (context, mails, _) {
                                  final int unread = unreadCount(mails);
                                  return Text(
                                    unread == 0 ? 'all_read'.tr() : 'unread_count'.plural(unread),
                                    style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurfaceVariant),
                                  );
                                },
                              ),
                            ),
                            if (_refreshing)
                              Padding(
                                padding: const EdgeInsets.only(right: 12.0),
                                child: SizedBox(width: 20.0, height: 20.0, child: CircularProgressIndicator(strokeWidth: 2.5, color: Theme.of(context).primaryColor)),
                              ),
                            SmallButton(onPressed: _refresh, title: 'refresh'.tr(), icon: Icons.refresh),
                          ],
                        ),
                      ),
                      ValueListenableBuilder<List<Mail>>(
                        valueListenable: inboxMails,
                        builder: (context, mails, _) => Column(
                          children: mails.map((mail) => MailWidget(mail: mail)).toList(),
                        ),
                      ),
                      const SizedBox(height: 5.0)
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        LanguagesWidget()
      ],
    );
  }
}

class MailWidget extends StatelessWidget {
  const MailWidget({Key? key, required this.mail}) : super(key: key);
  final Mail mail;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
      child: InkWell(
        onTap: () {
          markAsRead(mail);
          Navigator.pushNamed(context, '/read_message_route', arguments: mail);
        },
        child: Container(
          padding: const EdgeInsets.all(20.0),
          // height: 200.0,
          width: 500.0,
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(20.0),
              boxShadow: cardShadow(context),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // green point (unread messages only)
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    height: 12.0,
                    width: 12.0,
                    decoration: BoxDecoration(
                      color: mail.isUnread ? Theme.of(context).primaryColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20.0),
              // content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // sender + time
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(
                          mail.senderName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontWeight: mail.isUnread ? FontWeight.w600 : FontWeight.w500, height: 1),
                        )),
                        const SizedBox(width: 10.0),
                        Text(formatTime(mail.receivedAt), style: TextStyle(color: Colors.grey.withOpacity(0.7), fontWeight: FontWeight.w600, height: 1),)
                      ],
                    ),
                    const SizedBox(height: 8.0),
                    // subject
                    Text(
                      mail.subject,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13.0, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 4.0),
                    // preview
                    Text(
                      mail.preview,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12.0, fontWeight: FontWeight.w300),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

String getFlagIconByState(var state) {
  switch (state) {
    case languages.en:
      return 'assets/icons/usa_icon.png';
    case languages.es:
      return 'assets/icons/spain_icon.png';
    case languages.fr:
      return 'assets/icons/france_icon.png';
    case languages.de:
      return 'assets/icons/germany_icon.png';
  }
  return'';
}