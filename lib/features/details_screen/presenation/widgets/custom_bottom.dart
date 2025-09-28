import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  const CustomButtom({required this.text,required this.buttonSize,
    super.key,
  });

  final String text;
  final double? buttonSize;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: (){}, child: Text(text),
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(Color(0xff8D8998)),
      shadowColor: WidgetStatePropertyAll(Color(0xff8D8998)),
      minimumSize: WidgetStatePropertyAll(Size(80, buttonSize ?? 30)),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
      
    ),
    );
  }
}
