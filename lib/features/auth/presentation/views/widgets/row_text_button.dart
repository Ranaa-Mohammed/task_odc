import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/core/constants/app_styles.dart';

class RowTextButton extends StatelessWidget {
  const RowTextButton({super.key, this.onPressed, required this.text, required this.subText});

  final void Function()? onPressed;
  final String text, subText;

  @override
  Widget build(BuildContext context) {
    return Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        text,
                        style: TextStyle(
                          color: AppColors.primaryColor.withOpacity(0.5),
                        ),
                      ),
                      TextButton(
                        onPressed: onPressed,                        
                        child: Text(
                          subText,
                          style: AppStyles.textStyle14.copyWith(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  );
  }
}