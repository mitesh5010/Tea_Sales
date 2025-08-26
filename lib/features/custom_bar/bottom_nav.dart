import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BottomNavScreen extends StatefulWidget {
  final Widget child;
  const BottomNavScreen({super.key, required this.child});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  final _controller = NotchBottomBarController(index: 0);

  final List<String> _routes = [
    '/dashboard',
    '/reports',
    '/customers',
    '/add-sale',
  ];

  int _getCurrentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    return _routes.indexWhere((r) => location.startsWith(r));
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _getCurrentIndex(context);

    return Scaffold(
      extendBody: true,
      body: widget.child,
      bottomNavigationBar: AnimatedNotchBottomBar(
        notchBottomBarController: _controller,
        color: Colors.white,
        notchColor: const Color.fromRGBO(121, 85, 72, 1),
        showLabel: true,
        itemLabelStyle: const TextStyle(color: Colors.black),
        kIconSize: 24.0,
        kBottomRadius: 16.0,
        bottomBarItems: const [
          BottomBarItem(
            inActiveItem: Icon(Icons.dashboard, color: Colors.grey),
            activeItem: Icon(Icons.dashboard, color: Color.fromARGB(255, 255, 255, 255)),
            itemLabel: 'Home',
          ),
          BottomBarItem(
            inActiveItem: Icon(Icons.bar_chart, color: Colors.grey),
            activeItem: Icon(Icons.bar_chart, color: Color.fromARGB(255, 255, 255, 255)),
            itemLabel: 'Reports',
          ),
          BottomBarItem(
            inActiveItem: Icon(Icons.people, color: Colors.grey),
            activeItem: Icon(Icons.people, color: Color.fromARGB(255, 255, 255, 255)),
            itemLabel: 'Customers',
          ),
          BottomBarItem(
            inActiveItem: Icon(Icons.local_cafe, color: Colors.grey),
            activeItem: Icon(Icons.local_cafe, color: Color.fromARGB(255, 255, 255, 255)),
            itemLabel: 'Add',
          ),
        ],
        onTap: (index) {
          if (index != currentIndex) {
            context.go(_routes[index]);
          }
        },
      ),
    );
  }
}