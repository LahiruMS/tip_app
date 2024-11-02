import 'package:flutter/material.dart';
import 'package:tipapp/routes/routes.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 80,
      spacing: 80,
      direction: Axis.vertical,
      children: [
        const Text("home"),
         GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.qr);
          },
          child: const Text("Go to QR"),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.aboutUs);
          },
          child: const Text("About Us"),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.howItWorks);
          },
          child: const Text("How it works"),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.profile);
          },
          child: const Text("Profile"),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.reviews);
          },
          child: const Text("Reviews"),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.notifications);
          },
          child: const Text("Notifications"),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.history);
          },
          child: const Text("Tip history"),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.balance);
          },
          child: const Text("Tip balance"),
        ),
        const SizedBox(height: 40)
      ],
    );
  }
}
