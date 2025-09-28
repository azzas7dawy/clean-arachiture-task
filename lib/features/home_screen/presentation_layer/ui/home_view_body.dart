import 'package:clean_arachiture/core/strings.dart';
import 'package:clean_arachiture/core/styles.dart';
import 'package:clean_arachiture/features/details_screen/presenation/ui/details_view.dart';
import 'package:clean_arachiture/features/home_screen/presentation_layer/widgets/buttom_custom_widget.dart';
import 'package:clean_arachiture/features/home_screen/presentation_layer/widgets/card_custom_widget.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  int selectedIndex = 0;

  final List<String> list = [
    'All',
    'Popular',
    'Top Rated',
    'Upcoming',
    'Favorite',
    'Now Playing'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xffD3D6FF),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Expanded(
          child: Column(
            
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text(
                'Where Anime Comes Alive',
                style: AppStyles.headingStyle,
              ),
             
          
              
              SizedBox(
                height: 80,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(list.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: buildCustomButton(
                          text: list[index],
                          isSelected: selectedIndex == index,
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        ),
                      );
                    }),
                  ),
                ),
              ),
              SizedBox(
                height: 300, 
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
          Navigator.pushNamed(context, DetailsView.id);
                        },
                        child: AnimeCard(
                          imagePath: AppImages.card1,
                          rating: 0.6,
                          onStarPressed: () {},
                          title: 'Detective Conan',
                          subTitle: 'Mystery',
                        ),
                      ),
                      const SizedBox(width: 7),
                      AnimeCard(
                        imagePath: AppImages.card2,
                        rating: 0.9,
                        onStarPressed: () {},
                        title: 'Hunter x Hunter',
                        subTitle: 'Adventure',
                      ),
                      const SizedBox(width: 7),
                      AnimeCard(
                        imagePath: AppImages.card1,
                        rating: 0.3,
                        onStarPressed: () {},
                        title: 'Detective Conan',
                        subTitle: 'Mystery',
                      ),
                      const SizedBox(width: 7),
                      AnimeCard(
                        imagePath: AppImages.card2,
                        rating: 0.6,
                        onStarPressed: () {},
                        title: 'Hunter x Hunter',
                        subTitle: 'Adventure',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
