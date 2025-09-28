import 'package:clean_arachiture/core/styles.dart';
import 'package:clean_arachiture/features/details_screen/presenation/ui/detais_view_body.dart';
import 'package:clean_arachiture/features/details_screen/presenation/widgets/custom_bottom.dart';
import 'package:clean_arachiture/features/details_screen/presenation/widgets/custom_bottom_bar.dart';
import 'package:flutter/material.dart';

class DetailsView extends StatelessWidget {
  const DetailsView({super.key});
  static const String id = 'details_view';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color.fromARGB(255, 93, 70, 158),
      body: Column(
        children: [
          SizedBox(
            height: 450,
            child: Center(
              child: DemonSlayerLogo(),
              
            ),
          ),
SizedBox(height: 20,),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
              Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
  children: const [
    CustomButtom(text: 'Dark Fantasy', buttonSize: 38),
    CustomButtom(text: 'Action', buttonSize: 38),
    CustomButtom(text: 'Adventure', buttonSize: 38),
  ],
),
                Divider( color: Colors.grey, thickness: 2, ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    
                    children: [
                      Row(
                        children: [
                          Icon(Icons.remove_red_eye, color: Colors.grey),
                          SizedBox(width: 5),
                          Text('4M Views', style: AppStyles.subHeadingStyle.copyWith(color: Colors.grey),),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.thumb_up, color: Colors.grey),
                          SizedBox(width: 5),
                          Text('4M Likes', style: AppStyles.subHeadingStyle.copyWith(color: Colors.grey),),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.comment, color: Colors.grey),
                          SizedBox(width: 5),
                          Text('2K Comments', style: AppStyles.subHeadingStyle.copyWith(color: Colors.grey),),
                        ],
                      ),
                    ],
                  ),
                )
,
              
                Divider( color: Colors.grey, thickness: 2, ),
                // ExpandableTextCustom(),
                // SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Row(
                    children: [
                      Icon(Icons.description, color: const Color.fromARGB(255, 208, 46, 28),),
                      Text('Kimetsu no Yaiba follows', 
                      style: TextStyle(color: Colors.white, fontSize: 12,),),
                    ],
                  ),
                ),
        CustomBottomBar()
              ],
            ),
          )
        ],),      
            
    
      
    
      
    );
  }
}

