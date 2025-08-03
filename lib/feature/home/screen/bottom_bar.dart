// ignore_for_file: library_private_types_in_public_api

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hand_made_app/core/resources/app_color.dart';
import 'package:hand_made_app/core/resources/app_string.dart';
import 'package:hand_made_app/feature/auction/screen/auction_screen.dart';
import 'package:hand_made_app/feature/home/screen/homepage.dart';
import 'package:hand_made_app/feature/order/screen/odrer_screen.dart';
import 'package:hand_made_app/feature/home/screen/setting_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int selectedindex = 0;

  void _onItemTapped(int index) {
    setState(() {
      selectedindex = index;
    });
  }

  var screen = [
    const HomepageScreen(),
    const AuctionScreen(),
    const OrderScreen(),
    const SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[selectedindex],
      bottomNavigationBar: Container(
        // padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColor.lightbrownText.withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 3,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 5, left: 8, right: 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),

            // borderRadius: const BorderRadius.only(
            //   topLeft: Radius.circular(30.0),
            //   topRight: Radius.circular(30.0),
            // ),
            child: BottomNavigationBar(
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home),
                  label: AppStrings.home.tr(),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.shopping_bag),
                  //icons.CardGiftcard
                  label: AppStrings.auction.tr(),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.shopping_cart),
                  label: AppStrings.order.tr(),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.settings),
                  label: AppStrings.setting.tr(),
                ),
              ],
              currentIndex: selectedindex,
              unselectedItemColor: AppColor.brownText,
              selectedItemColor: AppColor.primary,
              backgroundColor: AppColor.background,
              elevation: 0,
              onTap: _onItemTapped,
              type: BottomNavigationBarType.fixed,
            ),
          ),
        ),
      ),
    );
  }
}
