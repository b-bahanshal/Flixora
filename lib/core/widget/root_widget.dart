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

  // List of taps, defined here so we can access widget properties
  final List<Widget> taps = [const HomeScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.formBackgroundColor,
      body: IndexedStack(index: _currentIndex, children: taps),
      bottomNavigationBar: _buildNavigationBar(),
    );
  }

  NavigationBar _buildNavigationBar() {
    return NavigationBar(
      // shadowColor: AppColors.backgroundColorDark,
      indicatorColor: AppColors.formBackgroundColor,
      onDestinationSelected: (int index) {
        setState(() {
          _currentIndex = index;
        });
      },

      selectedIndex: _currentIndex,
      elevation: 10,

      labelBehavior:
          NavigationDestinationLabelBehavior
              .alwaysShow, // لإظهار التسميات دائمًا
      labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
        final isSelected = states.contains(WidgetState.selected);
        return TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: isSelected ? AppColors.kPrimaryColor : AppColors.bodyTextColor,
        );
      }),

      backgroundColor: AppColors.formBackgroundColor,
      destinations: [
        NavigationDestination(
          icon:
              _currentIndex == 0
                  ? Icon(IconlyBold.home, color: AppColors.kPrimaryColor)
                  : const Icon(
                    IconlyLight.home,
                    color: AppColors.bodyTextColor,
                  ),
          label: "Home",
        ),

        NavigationDestination(
          icon:
              _currentIndex == 1
                  ? Icon(IconlyBold.search, color: AppColors.kPrimaryColor)
                  : const Icon(
                    IconlyLight.search,
                    color: AppColors.bodyTextColor,
                  ),
          label: "Search",
        ),
        NavigationDestination(
          icon:
              _currentIndex == 2
                  ? Icon(IconlyBold.bookmark, color: AppColors.kPrimaryColor)
                  : const Icon(
                    IconlyLight.bookmark,
                    color: AppColors.bodyTextColor,
                  ),
          label: "Wishlist",
        ),
        NavigationDestination(
          icon:
              _currentIndex == 3
                  ? Icon(IconlyBold.profile, color: AppColors.kPrimaryColor)
                  : const Icon(
                    IconlyLight.profile,
                    color: AppColors.bodyTextColor,
                  ),
          label: "profile",
        ),
      ],
    );
  }
}
