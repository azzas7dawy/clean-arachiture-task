
import 'package:clean_arachiture/features/details_screen/presenation/ui/details_view.dart';
import 'package:clean_arachiture/features/upgrade_screen/persentaion/ui/upgrade.dart';
import 'package:flutter/material.dart';

class CustomBottomBar extends StatelessWidget {
  const CustomBottomBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Color(0xff2C1E51),
      child:  Row(children: [
                              ElevatedButton(
             onPressed: (){
                Navigator.pushNamed(context, UpgradePlanPage.id);
             },
            
             child: Row(
               children: [
                 Icon(Icons.remove_red_eye, color: const Color.fromARGB(255, 227, 221, 245),size: 30,),
                 SizedBox(width: 5,),
                 Text("Preview"),
               ],
             ),
             style: ButtonStyle(
               minimumSize: WidgetStatePropertyAll(Size(150, 50)),
               backgroundColor: WidgetStatePropertyAll(Color(0xff8D8998)),
               shadowColor: WidgetStatePropertyAll(Color(0xff2C1E51)),
               ),
                              ),
                              Spacer(),
                              ElevatedButton(onPressed: (){}, child: Row(
             children: [
               Icon(Icons.play_arrow, color: const Color.fromARGB(255, 227, 221, 245),size: 30,),
               SizedBox(width: 5,),
               Text('Watch Now', style: TextStyle(color: const Color.fromARGB(255, 227, 221, 245)),),
             ],
                              ),
             style: ButtonStyle(
               minimumSize: WidgetStatePropertyAll(Size(150, 50)),
               backgroundColor: WidgetStatePropertyAll(Color(0xff2C1E51),),
               shadowColor: WidgetStatePropertyAll(Color(0xff2C1E51)),
             )),
                              
                              ],)
            
       ,
    );
  }
}