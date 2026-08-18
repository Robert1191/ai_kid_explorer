import 'package:flutter/material.dart';
import 'package:ai_kids_explorer/UI/Widgets/shared_background.dart';
import 'package:ai_kids_explorer/shared_parameters.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SharedBackground(
      childAlignment: Alignment.topLeft,
      showCharacters: true,
      child: Padding(
        padding: const EdgeInsets.only(left: 16, top: 20),
        child: Text(
          'Good evening, Edward!',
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
