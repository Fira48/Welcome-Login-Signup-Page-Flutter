import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants.dart';

class ScreenHeader extends StatelessWidget {
  final String title;
  final String assetPath;

  const ScreenHeader({
    super.key,
    required this.title,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: defaultPadding * 2),
        SvgPicture.asset(
          assetPath,
          height: 200,
        ),
        const SizedBox(height: defaultPadding * 2),
      ],
    );
  }
}
