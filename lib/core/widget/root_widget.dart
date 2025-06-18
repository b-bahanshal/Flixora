import 'dart:ui';

import 'package:flixora/core/theme/app_colors.dart';
import 'package:flixora/features/movies/presentation/home/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _currentIndex = 0;
  final List<Widget> taps = [const HomeScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // مهم لجعل الشفافية تعمل بشكل صحيح
      backgroundColor: AppColors.formBackgroundColor,
      body: IndexedStack(index: _currentIndex, children: taps),
      bottomNavigationBar: _buildTransparentNavBar(),
    );
  }

  Widget _buildTransparentNavBar() {
    return Container(
      // margin: const EdgeInsets.all(16), // هامش حول الشريط
      decoration: BoxDecoration(
        // borderRadius: BorderRadius.circular(24), // زوايا مدورة
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        // borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2), // شفافية بيضاء
              border: Border.all(
                color: Colors.white.withOpacity(0.2), // حد شفاف
                width: 1,
              ),
            ),
            child: _buildNavigationBarContent(),
          ),
        ),
      ),
    );
  }

  NavigationBar _buildNavigationBarContent() {
    return NavigationBar(
      height: 70, // ارتفاع الشريط
      backgroundColor: Colors.transparent,
      indicatorColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      selectedIndex: _currentIndex,
      onDestinationSelected: (index) => setState(() => _currentIndex = index),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
        final isSelected = states.contains(WidgetState.selected);
        return TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: isSelected ? AppColors.kPrimaryColor : AppColors.bodyTextColor,
        );
      }),
      destinations: [
        _buildNavItem(IconlyLight.home, IconlyBold.home, "Home", 0),
        _buildNavItem(IconlyLight.search, IconlyBold.search, "Search", 1),
        _buildNavItem(IconlyLight.bookmark, IconlyBold.bookmark, "Wishlist", 2),
        _buildNavItem(IconlyLight.profile, IconlyBold.profile, "Profile", 3),
      ],
    );
  }

  NavigationDestination _buildNavItem(
    IconData icon,
    IconData activeIcon,
    String label,
    int index,
  ) {
    return NavigationDestination(
      icon: Icon(
        _currentIndex == index ? activeIcon : icon,
        color:
            _currentIndex == index
                ? AppColors.kPrimaryColor
                : Colors.white.withOpacity(0.7),
      ),
      selectedIcon: Icon(activeIcon, color: AppColors.kPrimaryColor),
      label: label,
    );
  }
}
