
import 'package:flutter/material.dart';

class PlanCard extends StatelessWidget {
  final String title;
  final String priceLine;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;
  final IconData leadingIcon;
  final Color cardColor;
  final Color titleColor;
  final Color priceColor;
  final Color subtitleColor;

  const PlanCard({
    super.key,
    required this.title,
    required this.priceLine,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
    required this.leadingIcon,
    required this.cardColor,
    required this.titleColor,
    required this.priceColor,
    required this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: const Color(0xFF6A4DFF).withOpacity(0.16),
                  blurRadius: 20,
                  offset: const Offset(0, 12),
                )
              ]
            : [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: const Offset(0, 4),
                )
              ],
      ),
      padding: const EdgeInsets.all(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            // icon box
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFEDEBFF) : const Color(0xFFF7F5FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(leadingIcon, size: 36, color: const Color(0xFF5B3DD8)),
            ),
            const SizedBox(width: 14),

            // texts
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: titleColor)),
                  const SizedBox(height: 6),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                            text: priceLine,
                            style: TextStyle(fontWeight: FontWeight.w700, color: priceColor, fontSize: 14)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: subtitleColor)),
                ],
              ),
            ),

            // radio/check circle
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: isSelected ? null : Border.all(color: const Color(0xFFBFB6D8), width: 2),
                gradient: isSelected
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF7A4BFF), Color(0xFF4E2EFF)],
                      )
                    : null,
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 20)
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}