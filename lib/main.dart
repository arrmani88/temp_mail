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
import 'functions/device_frame.dart';
import 'functions/functions.dart';
import 'functions/precache_images.dart';
import 'globals/globals.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    EasyLocalization.ensureInitialized(),
    // Download the first screen's images before the app starts, so the loading
    // screen in web/index.html (removed on the first frame) never reveals a
    // page with images still missing. All four flags are included because the
    // starting language isn't known yet; the language panel shows them too.
    precacheAssetImages([
      'assets/icons/min_corner_circles.png',
      'assets/icons/email.png',
      for (final language in languages.values) getFlagIconByState(language),
    ]),
  ]);
  runApp(EasyLocalization(
    supportedLocales: const [Locale('fr'), Locale('es'), Locale('en'), Locale('de')],
    // fallbackLocale: const Locale('en'),
    // startLocale: const Locale('en'),
    saveLocale: true,
    path: 'assets/translations',
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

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
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      title: 'TempEmail',
      builder: applyDeviceFrameInsets,
      theme: ThemeData(
        primaryColor: const Color(0xff50C2C9),
        canvasColor: const Color(0xffE5E5E5),
        fontFamily: 'poppins',
      ),
      initialRoute: '/routes_holder',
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
    );
  }
}
