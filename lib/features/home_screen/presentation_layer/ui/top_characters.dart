import 'package:clean_arachiture/core/strings.dart';
import 'package:clean_arachiture/core/styles.dart';
import 'package:flutter/material.dart';

class TopCharacters extends StatelessWidget {
  const TopCharacters({super.key});

  @override
  Widget build(BuildContext context) {
    final characters = [
      {
        "name": "Gon Freecss",
        "anime": "Hunter x Hunter",
        "image": AppImages.Gon,
            
      },
      {
        "name": "Naruto Uzumaki",
        "anime": "Naruto",
        "image":AppImages.Naruto_shipp,
      },
       {
        "name": "Luffy",
        "anime": "One Piece",
        "image":AppImages.Luffy,
      },
       {
        "name": "Gon Freecss",
        "anime": "Hunter x Hunter",
        "image": AppImages.Gon,
            
      },
      {
        "name": "Luffy",
        "anime": "One Piece",
        "image":AppImages.Luffy,
      },
       {
        "name": "Gon Freecss",
        "anime": "Hunter x Hunter",
        "image": AppImages.Gon,
            
      },
    ];

    return SizedBox(
      height: 150,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(
            "Top Characters",
            style:AppStyles.headingStyle,
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 150,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: characters.length,
              itemBuilder: (context, index) {
                final char = characters[index];
                return Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage(char["image"]!),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      char["name"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      char["anime"]!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
