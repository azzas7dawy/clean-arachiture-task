import 'package:clean_arachiture/core/styles.dart';
import 'package:flutter/material.dart';

class AnimeCard extends StatelessWidget {
  final String imagePath;
  final double rating;
  final VoidCallback onStarPressed;
  final String title;
  final String subTitle;

  const AnimeCard({
    super.key,
    required this.imagePath,
    required this.rating,
    required this.onStarPressed,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox( 
      width: 170,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
      
          Stack(
            children: [
              Container(
                height: 200,
                width: 170,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      spreadRadius: 2,
                      blurRadius: 6,
                      offset: const Offset(2, 3),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 5,
                right: 8,
                child: Container(
                  height: 30,
                  width: 80,
                  // padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero, 
                        constraints: const BoxConstraints(), 
                        icon: const Icon(
                          Icons.star,
                          size: 18,
                          color: Color(0xFFCFB11F), // ذهبي
                        ),
                        onPressed: onStarPressed,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        rating.toString(),
                        style: AppStyles.subHeadingStyle.copyWith(
                          color: Colors.black,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6), 
      
          Text(
            title,
            style: AppStyles.subHeadingStyle.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          Text(
            subTitle,
            style: AppStyles.subHeadingStyle.copyWith(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
