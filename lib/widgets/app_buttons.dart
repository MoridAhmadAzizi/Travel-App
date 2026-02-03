import 'package:flutter/material.dart';
import 'package:travelapp/colors.dart';
import 'package:travelapp/widgets/app_text.dart';

class AppButtons extends StatelessWidget {
  final Color color;
  String? text;
  IconData? icon;
  final Color background;
  double size;
  final Color bordercolor;
  bool? isIcon;

  AppButtons({
    super.key,
    this.isIcon = false,
    this.text="Hi",
    this.icon,
    required this.size,
    required this.color,
    required this.background,
    required this.bordercolor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        border: Border.all(color: bordercolor, width: 1.0),
        borderRadius: BorderRadius.circular(15),
        color: background,
      ),
      child: isIcon == false
          ? Center(child: AppText(text: text!, color:color,))
          : Center(child: Icon(icon, color: color)),
    );
  }
}
