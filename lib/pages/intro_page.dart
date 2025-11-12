import 'package:flutter/material.dart';
import 'package:sneaka_sa/widgets/hero_section.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});
  //Variables

  //Methods

  //UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //Hero-Section
            HeroSection(
              imagePath: "lib/images/logo.png",
              title: "Step. Stand Out.",
              subtitle:
                  "Discover South Africa's original sneakers - made locally, worn Globally.",
              buttonText: "Shop now",
              onPressed: () => Navigator.pushNamed(context, '/homepage'),
            ),
          ],
        ),
      ),
    );
  }
}
