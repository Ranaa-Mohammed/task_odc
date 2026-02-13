import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/core/constants/app_styles.dart';


class CustomButtonIcon extends StatelessWidget {
   CustomButtonIcon({super.key, required this.text, this.onTap, this.color, this.colorText});

  final String text;
  final void Function()? onTap;
   Color? color;
   Color? colorText;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(62),
          color: color ?? AppColors.primaryColor,
          border: Border.all(
            color: AppColors.blackColor,
          ),
        ),
        child: Center(
          child:  Text(
              text,
              style: AppStyles.textStyle18.copyWith(
                color: colorText ?? AppColors.whiteColor,
              ),
            ),    
        ),
      ),
    );
  }
}
