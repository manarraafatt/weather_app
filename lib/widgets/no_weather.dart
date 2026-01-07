import 'package:flutter/material.dart';

class NoWeather extends StatelessWidget {
  const NoWeather({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("There is no weather 😔 Start",
          style: TextStyle(
            fontSize: 32,
          ),),Text("searching now 🔍",
          style: TextStyle(
            fontSize: 32,
          ),),
        ],
      ),
    );
  }
}