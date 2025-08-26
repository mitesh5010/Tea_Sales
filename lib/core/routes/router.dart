import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tea_sales/features/add_sales/add_sale_screen.dart';
import 'package:tea_sales/features/settings/setting_screen.dart';
import '../../features/custom_bar/bottom_nav.dart';
import '../../features/customers/customers_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/reports/report_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
   initialLocation: '/dashboard',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return BottomNavScreen(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/reports',
            builder: (context, state) => const ReportScreen(),
          ),
          GoRoute(
            path: '/customers',
            builder: (context, state) => const CustomersScreen(),
          ),
          GoRoute(
            path: '/add-sale',
            builder: (context, state) => const AddSaleScreen(),
          ),
        ],
      ),
      GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingScreen(),
          ),
    ],
  );
});
