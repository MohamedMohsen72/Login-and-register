import 'package:flutter/material.dart';

import '../Appcolor.dart';

class LogoText extends StatelessWidget {
  const LogoText({super.key});

  @override
  Widget build(BuildContext context) {
    return  ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          colors: [Appcolor.primary, Appcolor.sacandary],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height));
      },
      child: Text(
        'LOGO',
        style: TextStyle(
          fontSize: 60,
          fontWeight: FontWeight.w500,
          color: Colors.white, // لازم يكون أبيض علشان الـShader يشتغل
        ),
      ),
    );
  }
}
