import 'package:flutter/material.dart';
import 'package:easygrades/config/theme/app_theme.dart';

class MenuItem {
  final String title;
  final String link;
  final IconData icon;
  final Color? iconColor;
  final Color? textColor;

  const MenuItem({
    required this.title,
    required this.link,
    required this.icon,
    this.iconColor,
    this.textColor,
  });
}

const appMenuItems = <MenuItem>[
  MenuItem(
    title: 'Estudiantes', 
    link: '/estudiantes', 
    icon: Icons.school,
    iconColor: AppTheme.primaryBlue,
  ),
  MenuItem(
    title: 'Actividades', 
    link: '/actividades', 
    icon: Icons.assignment,
    iconColor: AppTheme.primaryBlue,
  ),
  MenuItem(
    title: 'Asignaturas', 
    link: '/asignaturas', 
    icon: Icons.book,
    iconColor: AppTheme.primaryBlue,
  ),
];

// Widget para renderizar elementos del menú con estilo consistente
class MenuItemWidget extends StatelessWidget {
  final MenuItem menuItem;
  final VoidCallback? onTap;
  final bool isSelected;

  const MenuItemWidget({
    super.key,
    required this.menuItem,
    this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.lightBlue : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: (menuItem.iconColor ?? AppTheme.primaryBlue).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            menuItem.icon,
            color: isSelected 
                ? AppTheme.primaryBlue 
                : (menuItem.iconColor ?? AppTheme.primaryBlue),
            size: 24,
          ),
        ),
        title: Text(
          menuItem.title,
          style: TextStyle(
            color: isSelected 
                ? AppTheme.primaryBlue 
                : (menuItem.textColor ?? AppTheme.textPrimary),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            fontSize: 16,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: Colors.grey[600],
          size: 16,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        onTap: onTap,
      ),
    );
  }
}

// Widget para crear un separador con spacing personalizado
class MenuSeparator extends StatelessWidget {
  final double height;
  final Color? color;

  const MenuSeparator({
    super.key,
    this.height = 16,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Divider(
        height: height,
        color: color ?? Colors.grey[600],
        thickness: 1,
      ),
    );
  }
}