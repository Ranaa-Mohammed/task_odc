import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_strings.dart';
import 'package:task_odc/core/constants/app_styles.dart';

class HeaderVerificationCode extends StatelessWidget {
  const HeaderVerificationCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 40),
                SizedBox(height: 50),
                Text(
                  AppStrings.enterVerificationCode,
                  style: AppStyles.textStyle28,
                ),
                SizedBox(height: 10),
                Text(
                  'We have send a Code to : +100******00',
                  style: AppStyles.textStyle14,
                ),
                SizedBox(height: 40),
      ],
    );
  }
}