import 'package:flutter/material.dart';

import '../custom_bar/top_bar.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBar(title: "Customers"),
      body: Center(child: Text("Customers Page")),
    );
  }
}
