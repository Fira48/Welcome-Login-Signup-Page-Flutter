import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const ResponsiveLayout({
    super.key,
    required this.child,
    this.maxWidth = 450,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 992) {
          // Desktop layout
          return Center(
            child: SizedBox(
              width: maxWidth,
              child: child,
            ),
          );
        } else {
          // Mobile/Tablet layout
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: child,
          );
        }
      },
    );
  }
}
