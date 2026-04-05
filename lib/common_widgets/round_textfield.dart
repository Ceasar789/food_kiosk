import 'package:flutter/material.dart';

class RoundTextfield extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final Widget? left;
  const RoundTextfield({
    Key? key,
    required this.hintText,
    required this.controller,
    this.left,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: left,
        hintText: hintText,
        filled: true,
        fillColor: Colors.grey[100],
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
      ),
      style: const TextStyle(fontFamily: 'Metropolis', fontSize: 16),
    );
  }
}
