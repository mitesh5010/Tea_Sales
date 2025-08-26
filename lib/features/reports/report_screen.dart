import 'package:flutter/material.dart';

import '../custom_bar/top_bar.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBar(title: "Reports"),
      body: Center(child: Text("Reports Page")),
    );
  }
}
