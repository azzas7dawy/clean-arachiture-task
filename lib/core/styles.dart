import 'package:flutter/material.dart';

class AppStyles {
  static TextStyle headingStyle = const TextStyle(
    fontWeight: FontWeight.w700,
    fontStyle: FontStyle.normal,
    fontSize: 24,
    height: 1.2, // لازم يكون رقم نسبي مش كبير زي 100
    letterSpacing: 0,
  );

  static TextStyle subHeadingStyle = const TextStyle(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: 16,
    height: 1.5,
    letterSpacing: 0,
  ).copyWith(
    color: const Color.fromARGB(255, 45, 61, 210).withOpacity(0.7),
  );
}
