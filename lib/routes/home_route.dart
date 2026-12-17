import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mail/constants/constants.dart';
import 'package:mail/data/mailbox.dart';
import 'package:mail/widgets/expiry_countdown.dart';
import 'package:mail/widgets/common_widgets.dart';
import 'package:mail/widgets/languages_widget.dart';
import 'package:mail/globals/globals.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail/bloc/languages_bloc.dart';
import 'package:mail/functions/functions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mail/widgets/marquee.dart';

class HomeRoute extends StatefulWidget {
  HomeRoute({Key? key}) : super(key: key);
  @override State<HomeRoute> createState() => _HomeRouteState();
}

class _HomeRouteState extends State<HomeRoute> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/icons/min_corner_circles.png', width: screenWidth(context) * 0.5, fit: BoxFit.fitWidth),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
            child: Center(
              child: SizedBox(
                width: 500.0,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 500.0, child: Align(alignment: Alignment.topLeft, child: IconButton(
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
                        padding: const EdgeInsets.all(0.0)
                    ))),
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 30.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(child: Text(
                                'your_email_address'.tr(),
                                style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),)
                              ),
                              const SizedBox(height: 30.0,),
                              Container(
                                width: 500.0,
                                decoration: BoxDecoration(border: Border.all(width: 1, color: Theme.of(context).colorScheme.outline)),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                                      child: Container(width: 60.0, child: Image.asset('assets/icons/email.png')),
                                    ),
                                    ValueListenableBuilder<String>(
                                      valueListenable: currentAddress,
                                      builder: (context, address, _) => SelectableText(address),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.only(top: 6.0, bottom: 12.0),
                                      child: ExpiryCountdown(),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 30.0),
                              Container(width: 500.0, child: RoundedButton(onPressed: () async {
                                try {
                                  await Clipboard.setData(ClipboardData(text: currentAddress.value));
                                  if (!context.mounted) return;
                                  showInfo(context, 'address_copied'.tr());
                                } catch (_) {
                                  // Browsers block the clipboard on non-HTTPS pages.
                                  if (!context.mounted) return;
                                  showInfo(context, 'copy_failed'.tr(), isError: true);
                                }
                              }, title: 'copy'.tr(), icon: Icons.copy)),
                              const SizedBox(height: 30.0),
                              Container(width: 500.0, child: RoundedButton(onPressed: () {
                                changeAddress();
                                showInfo(context, 'address_changed'.tr());
                              }, title: 'change'.tr(), icon: Icons.import_export_rounded,))
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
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
