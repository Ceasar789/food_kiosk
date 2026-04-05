import 'package:flutter/material.dart';

class OfferView extends StatelessWidget {
  final VoidCallback? onHome;
  const OfferView({super.key, this.onHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offers'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.orange),
          onPressed: onHome,
        ),
      ),
      body: const Center(child: Text('Offer content goes here.')),
    );
  }
}
