
  import 'package:clean_arachiture/core/styles.dart';
import 'package:flutter/material.dart';

Widget buildCustomButton({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        backgroundColor: isSelected
            ? const Color(0xFF302978) // Selected
            : const Color(0xFFDADCDD), // Unselected
        foregroundColor: isSelected ? Colors.white : Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: isSelected ? 4 : 0,
      ),
      onPressed: onTap,
      child: Text(
        text,
        style: isSelected
            ? AppStyles.subHeadingStyle.copyWith(color: Colors.blue)
            : AppStyles.subHeadingStyle,
      ),
    );
  }

