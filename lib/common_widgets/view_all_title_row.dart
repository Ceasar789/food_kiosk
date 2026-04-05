import 'package:flutter/material.dart';

class ViewAllTitleRow extends StatelessWidget {
  final String title;
  final VoidCallback onView;
  const ViewAllTitleRow({Key? key, required this.title, required this.onView})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Metropolis',
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          TextButton(
            onPressed: onView,
            child: const Text(
              'View All',
              style: TextStyle(
                fontFamily: 'Metropolis',
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
