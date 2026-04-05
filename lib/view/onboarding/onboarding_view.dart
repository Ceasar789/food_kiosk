import 'package:flutter/material.dart';
import '../../common_widgets/round_button.dart';
import '../main_tabview.dart/main_tabview.dart';

class OnboardingViewScreenOne extends StatelessWidget {
  const OnboardingViewScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(height: 40),

            // Centered image
            Image.asset(
              'assets/img/on_boarding_1.png',
              width: 300,
              height: 300,
              fit: BoxFit.contain,
            ),

            // Text below image
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Text(
                'Discover Fresh & Delightful Foods. Enjoy every bite, anytime and anywhere.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),

            // Next button
            Padding(
              padding: const EdgeInsets.only(bottom: 32.0),
              child: RoundButton(
                text: 'Next',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const SecondOnboardingScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondOnboardingScreen extends StatelessWidget {
  const SecondOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(height: 40),

            // Centered image
            Image.asset(
              'assets/img/on_boarding_3.png',
              width: 300,
              height: 300,
              fit: BoxFit.contain,
            ),

            // Text below image
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Text(
                'Cravings solved in just a few taps. Good food is always within reach.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),

            // Next button
            Padding(
              padding: const EdgeInsets.only(bottom: 32.0),
              child: RoundButton(
                text: 'Next',
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => const MainTabView(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
