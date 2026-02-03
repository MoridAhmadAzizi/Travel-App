import 'package:flutter/material.dart';
import 'package:travelapp/colors.dart';
import 'package:travelapp/widgets/app_text.dart';

class ReposiveButton extends StatelessWidget {
  bool? isreponsive;
  double? width;

  ReposiveButton({super.key, this.isreponsive=false, this.width=120});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        width: isreponsive==true?double.maxFinite:width,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.mainColor
        ),
        child: Row(
          mainAxisAlignment:isreponsive==true?MainAxisAlignment.spaceBetween:MainAxisAlignment.center,
          children: [
           isreponsive==true?Container( 
            margin: const EdgeInsets.only(left: 20),
            child: AppText(text: 'Book Trip Now', color: Colors.white,)):SizedBox(),
            Image.asset("images/button-one.png")
          ],
        ),
      ),
    );
  }
}
