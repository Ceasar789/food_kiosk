import 'package:flutter/material.dart';

class MoreView extends StatelessWidget {
  final VoidCallback? onHome;
  const MoreView({super.key, this.onHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('More'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.orange),
          onPressed: onHome,
        ),
      ),
      body: const Center(child: Text('More content goes here.')),
    );
  }
}
