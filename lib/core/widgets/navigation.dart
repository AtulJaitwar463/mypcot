import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_icons.dart';
import 'package:mypcot_app/features/Home/pages/main_home_page.dart';
import 'package:mypcot_app/core/widgets/bottom_navigation.dart';
import 'package:mypcot_app/features/Home/pages/custormerCard/customer_card.dart';
import 'package:mypcot_app/features/Home/widgets/dashboard_section.dart';
import 'package:mypcot_app/features/Home/widgets/date_section.dart';
import 'package:mypcot_app/features/Home/widgets/header_section.dart';
import 'package:mypcot_app/features/customer/pages/customer_page.dart';
import 'package:mypcot_app/features/khata/pages/khata_page.dart';
import 'package:mypcot_app/features/orders/pages/order_page.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _navIndex = 0; // NEW

late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();

    _pages = const [
      MainHomePage(),
      CustomerPage(),
      KhataPage(),
      OrderPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
       body: IndexedStack(
        index: _navIndex,
        children: _pages,
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: DashboardFab(
        onTap: () {},
      ),
      bottomNavigationBar: DashboardBottomNavBar(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
        items: const [
          NavItemData(iconPath: AppIcons.home, label: 'Home'),
          NavItemData(iconPath: AppIcons.customers, label: 'Customers'),
          NavItemData(iconPath: AppIcons.khata, label: 'Khata'),
          NavItemData(iconPath: AppIcons.orders, label: 'Orders'),
        ],
      ),
    );
  }
}