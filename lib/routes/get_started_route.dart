import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail/bloc/languages_bloc.dart';
import 'package:mail/constants/constants.dart';
import 'package:mail/data/storage.dart';
import 'package:mail/functions/functions.dart';
import 'package:mail/globals/globals.dart';
import 'package:mail/widgets/common_widgets.dart';
import 'package:mail/widgets/languages_widget.dart';
import 'package:easy_localization/easy_localization.dart';

/// Welcome screen, shown on a visitor's first visit only (see main.dart).
class GetStartedRoute extends StatefulWidget {
  const GetStartedRoute({Key? key}) : super(key: key);

  @override
  State<GetStartedRoute> createState() => _GetStartedRouteState();
}

class _GetStartedRouteState extends State<GetStartedRoute> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The flag and the language panel show the language the app started in.
    confirmedLanguage = getEnumFromLanguageCode(context.locale);
  }

  void _start() {
    storage.setBool(kSeenGetStartedKey, true);
    isLanguagesTabOpened = false;
    Navigator.pushReplacementNamed(context, '/routes_holder');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => LanguagesBloc(),
        child: Stack(
          children: [
            Image.asset('assets/icons/min_corner_circles.png', width: screenWidth(context) * 0.5, fit: BoxFit.fitWidth),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: Center(
                        child: SizedBox(
                          width: 500.0,
                          height: constraints.maxHeight,
                          child: Column(
                            children: [
                              Align(
                                alignment: Alignment.topLeft,
                                child: IconButton(
                                  onPressed: () => setState(() => isLanguagesTabOpened = true),
                                  icon: BlocBuilder<LanguagesBloc, languages?>(
                                    builder: (context, state) =>
                                        Image.asset(getFlagIconByState(confirmedLanguage), width: 45.0, height: 45.0),
                                  ),
                                  iconSize: 45.0,
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 30.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      const SizedBox(height: 50.0),
                                      Center(child: Image.asset('assets/icons/message_sent.png', height: screenHeight(context) * 0.25)),
                                      const SizedBox(height: 20.0),
                                      Center(child: Text('get_started_title'.tr(), textAlign: TextAlign.center, style: const TextStyle(fontSize: 20.0))),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 25.0),
                                        child: Center(
                                          child: Text('get_started_text'.tr(), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w200), textAlign: TextAlign.center),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 500.0,
                                        child: RoundedButton(icon: Icons.play_arrow_outlined, title: 'get_started'.tr(), onPressed: _start),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            // Not const: it reads isLanguagesTabOpened, so it must rebuild when the flag is tapped.
            // ignore: prefer_const_constructors
            LanguagesWidget(),
          ],
        ),
      ),
    );
  }
}
