import 'package:flutter/material.dart';

class DemonSlayerLogo extends StatelessWidget {
  const DemonSlayerLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 420,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/details.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),    
          Positioned(
               // top: 340,
              bottom: -80,
              right: 0,
              left: 0,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  
                  Center(
                    child: Container(
                      width: 270,
                      height: 250,
                      decoration: const BoxDecoration(
                        image: DecorationImage(image: AssetImage('assets/images/Group 15.png')),
                        // color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  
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
          ),
        ],
      ),
    );
  }
}
