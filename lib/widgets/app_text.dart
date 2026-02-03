import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final String text;
  final double size;
  final Color color;
  const AppText({super.key, 
  required this.text,
  this.size = 18,
  this.color=Colors.black54
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color:color,
        fontWeight: FontWeight.normal,
        fontSize: size,
      ),
    );
  }
}
