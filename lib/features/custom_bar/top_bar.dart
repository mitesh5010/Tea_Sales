import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tea_sales/core/theme/app_theme.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showSettings;

  const TopBar({
    Key? key,
    required this.title,
    this.showSettings = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: TeaAppTheme.primaryGradient,
        ),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          // Left Logo
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Image.asset(
              "assets/images/bg-paypool.png",
              height: 46,
              width: 46,
            ),
          ),
          const SizedBox(width: 12),

          // Page Title
          Expanded(
            child: Text(
              title,
              style: TeaAppTheme.textTheme.headlineLarge?.copyWith(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),

          // Settings Button
          if (showSettings)
            IconButton(
              icon: const Icon(Icons.settings, color: Colors.white),
              onPressed: () => context.push('/settings'),
            ),
          if (!showSettings) const SizedBox(width: 48), // balance spacing
        ],
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
