import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/features/auth/presentation/views/widgets/body_login_view.dart';

class LoginView extends StatelessWidget {
 const  LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.greyColor.withOpacity(0.9),
        body: BodyLoginView(),
         ),
    );
  }
}