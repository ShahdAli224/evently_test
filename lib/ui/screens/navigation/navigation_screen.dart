import 'package:evently_test/ui/screens/navigation/tabs/favorite/favorite_tab.dart';
import 'package:evently_test/ui/screens/navigation/tabs/home/home_tab.dart';
import 'package:evently_test/ui/screens/navigation/tabs/profile/profile_tab.dart';

import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_routes.dart';
import 'package:flutter/material.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  var selectedindex=0;
  var tabs=[HomeTab(),FavoriteTab(),ProfileTab()];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.offWhite,
        body: tabs[selectedindex],
        bottomNavigationBar: BuildBottomNavigation(),
        floatingActionButton: buildFAB(),
      ),
    );
  }

  buildFAB() => FloatingActionButton(
    onPressed: () {
      Navigator.push(context, AppRoutes.addEvent());
    },
    shape: CircleBorder(),
    backgroundColor: AppColors.blue,
    child: Icon(Icons.add, color: AppColors.white),
  );

  Widget BuildBottomNavigation() => Theme(
    data: ThemeData(canvasColor: AppColors.white),

    child: BottomNavigationBar(
      selectedItemColor: AppColors.blue,
      unselectedItemColor: AppColors.lightGrey,
      currentIndex: selectedindex,
      onTap: (newIndex){
        selectedindex=newIndex;
        setState(() {

        });
      },
      items: [
        buildBottomNavigationBarItem(Icons.home, "Home"),
        buildBottomNavigationBarItem(Icons.favorite_border_rounded, "Favorite"),
        buildBottomNavigationBarItem(Icons.person, "Profile"),
      ],
    ),
  );

  BottomNavigationBarItem buildBottomNavigationBarItem(
    IconData iconData,
    String label,
  ) => BottomNavigationBarItem(icon: Icon(iconData), label: label);
}
