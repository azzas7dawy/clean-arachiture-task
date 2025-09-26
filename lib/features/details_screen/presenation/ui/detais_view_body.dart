import 'package:flutter/material.dart';

class DemonSlayerLogo extends StatelessWidget {
  const DemonSlayerLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          // الخلفية (الصورة)
          Container(
            width: double.infinity,
            height: 350,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/details.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),    
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // الدائرة البيضاء
                Container(
                  width: 270,
                  height: 270,
                  decoration: const BoxDecoration(
                    image: DecorationImage(image: AssetImage('assets/images/Group 15.png')),
                    // color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                // الجزء الأحمر
                // Positioned(
                //   right: 0,
                //   child: Container(
                //     width: 130,
                //     height: 160,
                //     decoration: const BoxDecoration(
                //       color: Colors.red,
                //       shape: BoxShape.circle,
                //     ),
                //   ),
                // ),
                // النص
                // Column(
                //   mainAxisSize: MainAxisSize.min,
                //   children: const [
                //     Text(
                //       "",
                //       style: TextStyle(
                //         fontSize: 28,
                //         fontWeight: FontWeight.bold,
                //         fontFamily: '',
                //       ),
                //     ),
                //     Text(
                //       "",
                //       style: TextStyle(
                //         fontSize: 28,
                //         fontWeight: FontWeight.bold,
                //         fontFamily: 'DemonFont',
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
