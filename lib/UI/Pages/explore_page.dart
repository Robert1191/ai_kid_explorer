import 'package:ai_kids_explorer/shared_parameters.dart';
import 'package:flutter/material.dart';
import 'package:ai_kids_explorer/UI/Widgets/shared_background.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SharedBackground(
      childAlignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 16, top: 20),
        child: Text(
          'Hi this is Explore!',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColours.textColor,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
      ),
    );
  }
}
