import 'package:flutter/material.dart';

import '../custom_bar/top_bar.dart';

class AddSaleScreen extends StatelessWidget {
  const AddSaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBar(title: "Add Sales"),
      body: Center(child: Text("Sales Page")),
    );
  }
}
