import 'package:flutter/material.dart';

class SharedBackground extends StatelessWidget {
  const SharedBackground({
    super.key,
    required this.child,
    this.childAlignment = Alignment.center,
    this.showBottomCenter = true,
    this.enableSafeArea = true,
    this.showCharacters = false,
  });

  final Widget child;
  final Alignment childAlignment;
  final bool showBottomCenter;
  final bool enableSafeArea;
  final bool showCharacters;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final landscapeHeight = size.height * 0.4;
    final grassHeight = size.height * 0.4;
    final characterPosition = size.height * 0.3;

    final content = Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: landscapeHeight,
          child: Image.asset(
            'assets/images/background/vertical_background.png',
            fit: BoxFit.fill,
            alignment: showBottomCenter
                ? Alignment.topCenter
                : Alignment.center,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: grassHeight,
          child: Image.asset(
            'assets/images/background/vertical_foreground_grass.png',
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
          ),
        ),
        if (showCharacters)
          Positioned(
            bottom: characterPosition,
            left: 0,
            right: 0,
            child: SafeArea(
              top: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        'assets/images/characters/explorer_boy.png',
                        height: size.height * 0.22,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                      ),
                      
                      Image.asset(
                        'assets/images/characters/ai_robot.png',
                        height: size.height * 0.22,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        SafeArea(
          child: Align(alignment: childAlignment, child: child),
        ),
      ],
    );

    if (!enableSafeArea) {
      return content;
    }

    return content;
  }
}
