import 'package:flutter/material.dart';

class MenuView extends StatelessWidget {
  final VoidCallback? onHome;
  const MenuView({super.key, this.onHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.orange),
          onPressed: onHome,
        ),
      ),
      body: const Center(child: Text('Menu content goes here.')),
    );
  }
}
