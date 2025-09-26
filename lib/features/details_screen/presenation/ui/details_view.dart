import 'package:clean_arachiture/core/strings.dart';
import 'package:clean_arachiture/features/details_screen/presenation/ui/detais_view_body.dart';
import 'package:flutter/material.dart';

class DetailsView extends StatelessWidget {
  const DetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xff2C1E51),
      body: Column(
        children: [
          SizedBox(
            height: 680,
            child: Center(
              child: DemonSlayerLogo(),
              
            ),
          ),
SizedBox(height: 20,),
          SizedBox(
            // height:690,
            child: Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: (){}, child: Text("Button 1")),
                  ElevatedButton(onPressed: (){}, child: Text("Button 2")),
                  ElevatedButton(onPressed: (){}, child: Text("Button 3")),
                ],
              ),
              Divider( color: Colors.white, thickness: 2, ),
              Row(children: [
                Row(children: [
                  Icon(Icons.remove_red_eye, color: Colors.amber,),
                  Text('4M  Views', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                ],),
                Spacer(),
                Row(children: [
                  Icon(Icons.thumb_up, color: Colors.amber,),
                  Text('4M  Likes', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                ],)
              ],),
              Row(children: [
                Row(children: [
                  Icon(Icons.comment, color: Colors.amber,),
                  Text('4M  Comments', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                ],),
              
              ],),
                 Divider( color: Colors.white, thickness: 2, ),
                 Text('Description', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),),
                 SizedBox(height: 10,),
                 Row(children: [
                  ElevatedButton(
                    onPressed: (){},
                    child: Text("Preview"),
                    style: ButtonStyle(
                      minimumSize: WidgetStatePropertyAll(Size(150, 50)),
                      backgroundColor: WidgetStatePropertyAll(Color(0xff2C1E51),),
                      shadowColor: WidgetStatePropertyAll(Color(0xff2C1E51)),
                      ),
                  ),
                  Spacer(),
                  ElevatedButton(onPressed: (){}, child: Text('Watch Now'),
                    style: ButtonStyle(
                      minimumSize: WidgetStatePropertyAll(Size(150, 50)),
                       backgroundColor: WidgetStatePropertyAll(Color(0xff2C1E51),),
                      shadowColor: WidgetStatePropertyAll(Color(0xff2C1E51)),
                       
                      )),
                  
                  ],),
              
                ],
              ),
            ),
          )
        ],),      
            
    
      
    
      
    );
  }
}