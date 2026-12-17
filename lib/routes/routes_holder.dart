import 'dart:math' as math;

import 'package:cuberto_bottom_bar/cuberto_bottom_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mail/constants/constants.dart';
import 'package:mail/widgets/drawer.dart';
import 'home_route.dart';
import 'inbox_route.dart';
import 'package:mail/globals/globals.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail/bloc/languages_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mail/functions/functions.dart';

class RoutesHolder extends StatefulWidget {
  const RoutesHolder({Key? key}) : super(key: key);
  @override _RoutesHolderState createState() => _RoutesHolderState();
}
class _RoutesHolderState extends State<RoutesHolder> with SingleTickerProviderStateMixin {
  late int currentPage;
  late PageController tabBarController;
  late List<Tabs> tabs = [];

  @override
  void initState() {
    super.initState();
    currentPage = 0;
    tabs.add(Tabs(Icons.home, 'home'));
    tabs.add(Tabs(Icons.inbox, 'inbox'));
    tabBarController = PageController(initialPage: 0);
  }

  @override
  void didChangeDependencies() {
    confirmedLanguage = getEnumFromLanguageCode(context.locale);
    print('........................');
    print(confirmedLanguage);
    print(context.locale);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final double width = screenWidth(context);
    final double bottomBarPadding = width > 500.0 ? (width - 500.0) * 0.5 : 0.0;
    // Space between the bar and the bottom of the screen. Where there is a
    // home indicator (iPhones, and the iPhone frame on computers) the bar sits
    // lower than the safe area, as iOS tab bars do, but stays clear of the
    // indicator itself. Elsewhere it keeps a 5px margin.
    final double barGap = math.max(5.0, MediaQuery.paddingOf(context).bottom - 12.0);
    return Scaffold(
      body: BlocProvider(
        create: (context) => LanguagesBloc(),
        child: PageView(
          controller: tabBarController,
          physics: const NeverScrollableScrollPhysics(),
          children: <Widget> [
            HomeRoute(),
            InboxRoute(),
          ],
      ),
),
      endDrawer: MyDrawer(),
      // The bottom safe area is replaced by barGap: removing it here also stops
      // CubertoBottomBar's own SafeArea from adding it back inside the bar.
      bottomNavigationBar: MediaQuery.removePadding(
        context: context,
        removeBottom: true,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: bottomBarPadding),
            child: Padding(
              padding: EdgeInsets.fromLTRB(24.0, 5.0, 24.0, barGap),
              child: CubertoBottomBar(
                drawer: const CubertoDrawer(style: CubertoDrawerStyle.endDrawer),
                barBorderRadius: BorderRadius.circular(15.0),
                key: const Key("BottomBar"),
                inactiveIconColor: Colors.black,
                tabStyle: CubertoTabStyle.styleFadedBackground,
                selectedTab: currentPage,
                tabs: tabs.map((value) => TabData(
                  key: Key(value.titleKey),
                  iconData: value.icon,
                  title: value.titleKey.tr(),
                  tabColor: const Color(0xff6AE0D9),
                  tabGradient: getGradient())
                ).toList(),
                onTabChangedListener: (position, title, color) {
                  setState(() {
                    isLanguagesTabOpened = false;
                    currentPage = position;
                    tabBarController.jumpToPage(position);
                  });
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    tabBarController.dispose();
    super.dispose();
  }
}

class Tabs {
  final IconData icon;
  /// Translation key, translated in build() so the label follows language changes.
  final String titleKey;
  Tabs(this.icon, this.titleKey);
}

getGradient() {
  return LinearGradient(
    colors: [const Color(0xff6AE0D9).withOpacity(0.5), const Color(0xff6AE0D9).withOpacity(0.2)],
    stops: const [0.0, 0.7]
  );
}

