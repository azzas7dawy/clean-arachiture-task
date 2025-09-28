import 'package:clean_arachiture/features/home_screen/presentation_layer/ui/home_view_body.dart';
import 'package:clean_arachiture/features/home_screen/presentation_layer/ui/top_characters.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
   static const String id = 'HomeView';

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
         gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
           const Color.fromARGB(255, 130, 132, 245), 
           const Color.fromARGB(255, 208, 204, 224),  
             Colors.white,  
          // const Color.fromARGB(255, 229, 229, 237), // درجة تانية أفتح
            // const Color.fromARGB(255, 168, 169, 179), 
        ],
        stops: const [
          0.0, // بداية اللون الأول
          0.02, // اللون التاني يبدأ من نص المسافة
          1.0, // الأبيض في الآخر
        ],
      

      ),

        ),
        child: Column(
          children: [
            SizedBox(
              height: 500,
              width: double.infinity,
              child: HomeViewBody()),
            SizedBox(height: 20,),
            SizedBox(
              height: 200,
              child: TopCharacters()),
            SizedBox(height: 20,),
          ],
        ),
      ),
      
    );
  }
}