import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/core/constants/app_styles.dart';
import 'package:task_odc/core/helpers/custom_button_icon.dart';
import 'package:task_odc/features/settings.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.whiteColor.withOpacity(0.9),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: .center,
          children: [
            SizedBox(height: 100,),
                 Center(
                   child: Text(
                          'welcome to home',
                          style: AppStyles.textStyle30.copyWith(
                            color: AppColors.blackColor,
                          ),
                   ),
                 ),
                  SizedBox(height: 100,),
                 CustomButtonIcon(
                  text: 'settting',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Settings(),));
                  },
                  ),
          ],
        ),
      ),
    );
  }
}