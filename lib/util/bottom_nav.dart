import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:easygrades/config/theme/app_theme.dart';

class BottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;
  
  const BottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: GNav(
          selectedIndex: selectedIndex,
          onTabChange: onTap,
          color: Colors.grey[600]!,
          activeColor: Colors.white,
          tabActiveBorder: Border.all(color: Colors.white),
          tabBackgroundColor: AppTheme.primaryBlueDark,
          mainAxisAlignment: MainAxisAlignment.center,
          gap: 8,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          duration: const Duration(milliseconds: 300),
          tabs: const [
            GButton(
              icon: Icons.home,
              text: 'Home',
              iconSize: 36,
            ),
            GButton(
              icon: Icons.add,
              text: 'Agregar',
              iconSize: 36,
            ),
          ],
        ),
    );
  }
}