import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/features/auth/presentation/views/widgets/body_reset_password_view.dart';


class ResetPasswordView extends StatelessWidget {
 const  ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor.withOpacity(0.9),
        body: BodyResetPasswordView(),
         ),
    );
  }
}