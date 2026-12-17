import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'routes/get_started_route.dart';
import 'routes/routes_holder.dart';
import 'routes/read_message_route.dart';
import 'routes/faq_route.dart';
import 'routes/privacy_policy_route.dart';
import 'routes/feedback_route.dart';
import 'routes/about_route.dart';
import 'routes/contact_route.dart';
import 'data/mailbox.dart';
import 'data/storage.dart';
import 'functions/device_frame.dart';
import 'functions/functions.dart';
import 'functions/precache_images.dart';
import 'globals/globals.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initStorage();
  loadMailbox();
  loadThemeMode();
  final bool firstVisit = !(storage.getBool(kSeenGetStartedKey) ?? false);
  await Future.wait([
    EasyLocalization.ensureInitialized(),
    // Download the first screen's images before the app starts, so the loading
    // screen in web/index.html (removed on the first frame) never reveals a
    // page with images still missing. All four flags are included because the
    // starting language isn't known yet; the language panel shows them too.
    precacheAssetImages([
      'assets/icons/min_corner_circles.png',
      for (final language in languages.values) getFlagIconByState(language),
      if (firstVisit) 'assets/icons/message_sent.png' else 'assets/icons/email.png',
    ]),
  ]);
  runApp(EasyLocalization(
    supportedLocales: const [Locale('fr'), Locale('es'), Locale('en'), Locale('de')],
    // fallbackLocale: const Locale('en'),
    // startLocale: const Locale('en'),
    saveLocale: true,
    path: 'assets/translations',
    child: MyApp(firstVisit: firstVisit),
  ));
}

class MyApp extends StatefulWidget {
  /// First visits start on the Get Started screen.
  final bool firstVisit;

  const MyApp({Key? key, this.firstVisit = false}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, _) => MaterialApp(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        title: 'TempEmail',
        builder: deviceFrameBuilder,
        theme: buildAppTheme(Brightness.light),
        darkTheme: buildAppTheme(Brightness.dark),
        themeMode: mode,
        initialRoute: widget.firstVisit ? '/get_started_route' : '/routes_holder',
        routes: {
          '/get_started_route': (context) => const GetStartedRoute(),
          '/routes_holder': (context) => RoutesHolder(),
          '/read_message_route': (context) => const ReadMessageRoute(),
          '/faq_route': (context) => const FaqRoute(),
          '/privacy_policy_route': (context) => const PrivacyPolicyRoute(),
          '/feedback_route': (context) => const FeedbackRoute(),
          '/about_route': (context) => const AboutRoute(),
          '/contact_route': (context) => const ContactRoute(),
        },
      ),
    );
  }
}
