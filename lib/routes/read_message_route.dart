import 'package:flutter/material.dart';
import 'package:mail/constants/constants.dart';
import 'package:mail/data/mailbox.dart';
import 'package:mail/data/sample_mails.dart';
import 'package:mail/theme/app_theme.dart';
import 'package:mail/widgets/common_widgets.dart';
import 'package:easy_localization/easy_localization.dart';

class ReadMessageRoute extends StatelessWidget {
  const ReadMessageRoute({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Mail mail = ModalRoute.of(context)?.settings.arguments as Mail? ?? kSampleMails.first;
    const headerStyle = TextStyle(fontWeight: FontWeight.w400, fontSize: 13.0);

    return Scaffold(
      body: Stack(
        children: [
          Image.asset('assets/icons/min_corner_circles.png', width: screenWidth(context) * 0.5, fit: BoxFit.fitWidth),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SmallButton(onPressed: () {
                      Navigator.pop(context);
                    }, title: 'back'.tr(), icon: Icons.arrow_left_rounded),
                    const SizedBox(height: 10.0),
                    Container(
                      padding: const EdgeInsets.all(25.0),
                      height: 500.0,
                      width: 500.0,
                      decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(20.0),
                          boxShadow: cardShadow(context),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(mail.subject, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
                          const Padding(child: Divider(color: Colors.grey), padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0)),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(30.0),
                                child: Image.asset('assets/images/blank_profile_picture.jpeg', height: 50.0, width: 50.0,),
                              ),
                              const SizedBox(width: 15.0),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('from'.tr() + mail.senderName, style: headerStyle.copyWith(fontWeight: FontWeight.w600)),
                                  Text(mail.senderAddress, style: headerStyle.copyWith(color: Colors.grey)),
                                  const SizedBox(height: 4.0),
                                  Text('to'.tr() + currentAddress.value, style: headerStyle),
                                  Text('date'.tr() + formatDateTime(mail.receivedAt), style: headerStyle),
                                ],
                              )),
                            ],
                          ),
                          const Padding(child: Divider(color: Colors.grey), padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0)),
                          Expanded(
                            child: SingleChildScrollView(
                              child: SizedBox(
                                width: double.infinity,
                                child: SelectableText(mail.body, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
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
