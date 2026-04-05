import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  final VoidCallback? onHome;
  const ProfileView({super.key, this.onHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.orange),
          onPressed: onHome,
        ),
      ),
      body: const Center(child: Text('Profile content goes here.')),
    );
  }
}
