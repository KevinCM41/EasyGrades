import 'package:easygrades/presentation/menu/menu_items.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:easygrades/config/theme/app_theme.dart';

class AgregarScreen extends StatelessWidget {
  const AgregarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: AppTheme.backgroundGrey,
        ),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
          itemCount: appMenuItems.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final menuItem = appMenuItems[index];
            return MenuItemWidget(
              menuItem: menuItem,
              onTap: () {
                context.push(menuItem.link);
              },
            );
          },
        ),
      ),
    );
  }
}

