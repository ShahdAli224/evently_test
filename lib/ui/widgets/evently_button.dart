import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_styles.dart';


class EventlyButton extends StatelessWidget {
  String text;
  Color backgroundColor;
  TextStyle textStyle;
  Widget? icon;
  VoidCallback onPress;
   EventlyButton({super.key,required this.text,
    this.backgroundColor=AppColors.blue,
    this.textStyle=AppStyles.white18Medium,
    this.icon,
   required this.onPress});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))

        ),
        onPressed: onPress,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if(icon!=null)...[
          icon!,
          SizedBox(width: 24,)

        ],
        Text(text,style: textStyle,)
      ],
    ));
  }
}
