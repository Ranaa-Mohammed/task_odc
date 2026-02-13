import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/core/constants/app_strings.dart';
import 'package:task_odc/core/helpers/custom_button_icon.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_states.dart';
import 'package:task_odc/features/auth/presentation/views/widgets/header_verification_code.dart';
import 'package:task_odc/features/auth/presentation/views/widgets/otp_input.dart';
import 'package:task_odc/features/auth/presentation/views/widgets/row_text_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_odc/features/home.dart';

class EnterVerificationCodeView extends StatelessWidget {
   EnterVerificationCodeView({super.key, required this.token});

   final String token;


  TextEditingController codeController = .new();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor.withOpacity(0.9),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: BlocConsumer<AuthCubit, AuthStates>(
              listener: (context, state) {
                if (state is ResetPasswordSuccessState) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.message)),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => Home()),
      );
    }

              },
              builder: (context, state) {
                                final authCubit = context.read<AuthCubit>(); 
                return Column(
                children: [
                  HeaderVerificationCode(),
                  OtpInput( onCompleted: (otp) {
    context.read<AuthCubit>().resetPassword(
          reset_token: token,
          code: otp,
        );
  },),
                  SizedBox(height: 80),
                  //CustomButtonIcon(
                   // text: AppStrings.continueString, 
                  //  onTap: () {
                  //    authCubit.resetPassword(
                   //     resetToken: token,
                    //      otp: codeController.text.trim(),
                    //      );
                   // }
                   // ),
                  SizedBox(height: 10),
                  RowTextButton(
                    text: 'Didn’t receive the OTP?',
                    subText: 'Resend.',
                    onPressed: () {},
                  ),
                ],
              );
              },
               ),
          ),
        ),
      ),
    );
  }
}
