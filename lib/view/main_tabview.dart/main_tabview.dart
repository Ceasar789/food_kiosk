import 'package:flutter/material.dart';
import 'package:food_kiosk/common/color_extension.dart';
import 'package:food_kiosk/common_widgets/tab_button.dart';

import '../home/home_view.dart';
import '../menu/menu_view.dart';
import '../more/more_view.dart';
import '../offer/offer_view.dart';
import '../profile/profile_view.dart';

class MainTabView extends StatefulWidget {
  const MainTabView({super.key});

  @override
  State<MainTabView> createState() => _MainTabViewState();
}

class _MainTabViewState extends State<MainTabView> {
  int selectedTab = 2;

  final PageStorageBucket storageBucket = PageStorageBucket();

  Widget currentPage = const HomeView();

  void updateTab(int index, Widget page) {
    if (selectedTab == index) return;

    setState(() {
      selectedTab = index;
      currentPage = page;
    });
  }

  void _goHome() => updateTab(2, const HomeView());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (selectedTab != 2) {
          _goHome();
          return false;
        }
        return true;
      },
      child: Scaffold(
        body: Builder(
          builder: (context) {
            return PageStorage(bucket: storageBucket, child: currentPage);
          },
        ),

        backgroundColor: const Color(0xfff5f5f5),
        floatingActionButtonLocation:
            FloatingActionButtonLocation.miniCenterDocked,

        floatingActionButton: SizedBox(
          width: 60,
          height: 60,
          child: FloatingActionButton(
            onPressed: () {
              updateTab(2, const HomeView());
            },
            shape: const CircleBorder(),
            backgroundColor: selectedTab == 2
                ? TColor.primary
                : TColor.placeholder,
            child: Image.asset(
              "assets/img/tab_home.png",
              width: 30,
              height: 30,
            ),
          ),
        ),

        bottomNavigationBar: Builder(
          builder: (context) {
            return BottomAppBar(
              surfaceTintColor: TColor.white,
              shadowColor: Colors.black,
              elevation: 1,
              notchMargin: 12,
              height: 64,
              shape: const CircularNotchedRectangle(),
              child: SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TabButton(
                      icon: "assets/img/tab_menu.png",
                      isSelected: selectedTab == 0,
                      onTap: () => updateTab(0, MenuView(onHome: _goHome)),
                    ),
                    TabButton(
                      icon: "assets/img/tab_offer.png",
                      isSelected: selectedTab == 1,
                      onTap: () => updateTab(1, OfferView(onHome: _goHome)),
                    ),

                    const SizedBox(width: 40),

                    TabButton(
                      icon: "assets/img/tab_profile.png",
                      isSelected: selectedTab == 3,
                      onTap: () => updateTab(3, ProfileView(onHome: _goHome)),
                    ),
                    TabButton(
                      icon: "assets/img/tab_more.png",
                      isSelected: selectedTab == 4,
                      onTap: () => updateTab(4, MoreView(onHome: _goHome)),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
