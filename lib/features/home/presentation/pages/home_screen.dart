import 'package:flutter/material.dart';
import 'package:gym_app/core/utils/widgets/custom_nav_bar_item_widget.dart';
import 'package:gym_app/features/exercises/presentation/pages/exercises.dart';
import 'package:gym_app/features/gym_club/presentation/pages/gym_club.dart';
import 'package:gym_app/features/home/presentation/pages/home_content.dart';
import 'package:gym_app/features/profile/presentation/pages/profile.dart'
    show Profile;
import 'package:gym_app/features/settings/settings.dart' show Settings;

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> _pages = [
    HomeContent(),
    GymClub(),
    Exercises(),
    Profile(),
    Settings(),
  ];

  void onTabTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: _pages),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [
              CustomBottomNavItem(
                icon: Icons.home,
                label: 'الرئيسية',
                isSelected: currentIndex == 0,
                onTap: () => onTabTapped(0),
              ),
              CustomBottomNavItem(
                icon: Icons.fitness_center,
                label: 'النادي',
                isSelected: currentIndex == 1,
                onTap: () => onTabTapped(1),
              ),
              CustomBottomNavItem(
                icon: Icons.fitness_center,
                label: 'التمارين',
                isSelected: currentIndex == 2,
                onTap: () => onTabTapped(2),
              ),
              CustomBottomNavItem(
                icon: Icons.person_2_outlined,
                label: 'الملف الشخصي',
                isSelected: currentIndex == 3,
                onTap: () => onTabTapped(3),
              ),
              CustomBottomNavItem(
                icon: Icons.settings,
                label: 'الإعدادات',
                isSelected: currentIndex == 4,
                onTap: () => onTabTapped(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
