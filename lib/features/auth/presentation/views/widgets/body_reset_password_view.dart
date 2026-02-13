import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/core/constants/app_strings.dart';
import 'package:task_odc/core/constants/app_styles.dart';
import 'package:task_odc/core/helpers/custom_button_icon.dart';
import 'package:task_odc/core/helpers/custom_text_form_field.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_states.dart';
import 'package:task_odc/features/auth/presentation/views/enter_verification_code_view.dart';
import 'package:task_odc/features/auth/presentation/views/widgets/row_text_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class BodyResetPasswordView extends StatefulWidget {
  const BodyResetPasswordView({super.key});

  @override
  State<BodyResetPasswordView> createState() => _BodyResetPasswordViewState();
}

class _BodyResetPasswordViewState extends State<BodyResetPasswordView> {
       final TextEditingController _emailController = TextEditingController();

           @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: BlocConsumer<AuthCubit, AuthStates>(
              listener: (context, state) {
                 if (state is ForgotPasswordSuccessState) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.message)),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => EnterVerificationCodeView( token: state.token,)),
      );
    }

    if (state is ForgotPasswordErrorState) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.errorMessage)),
      );
    }
              },
              builder: (context, state) {
                final authCubit = context.read<AuthCubit>(); 
                return Column(
                children: [
                const  SizedBox(height: 40,),
                 // CustomAppBar(),
                const   SizedBox(height: 200,),
                const   Text(
                    AppStrings.resetPass,
                    style: AppStyles.textStyle30,
                   ),
                 const  SizedBox(height: 20,),
               const    Text(
                    AppStrings.resetPassdesc,
                    style: AppStyles.textStyle14,
                   ),
                const   SizedBox(height: 40,),
                   CustomTextFormField(
                          controller: _emailController,
                          prefixIcon: Icons.email,
                          text: 'Email Adress',
                          textInputAction: TextInputAction.none,
                          textInputType: TextInputType.emailAddress,
                        ),
                     const   SizedBox(height: 30,),
                        CustomButtonIcon(
                          text: AppStrings.continueString,
                          onTap: () {
                            authCubit.forgotPassword(_emailController.text);
                          //  Navigator.push(context, MaterialPageRoute(builder: (context) => EnterVerificationCodeView(),));
                          },
                          ),
                      const    SizedBox(height: 20,),
                          TextButton(
                            onPressed: () {
                              
                            },
                             child:  Text(
                    AppStrings.returnToSingIn,
                    style: AppStyles.textStyle14.copyWith(
                      color: AppColors.primaryColor,
                    ),
                   ),
                             ),
                          const    SizedBox(height: 90,),
                             RowTextButton(
                              text: AppStrings.create, 
                              subText: AppStrings.newAccount,
                              onPressed: () {
                                
                              },
                              ),
                ],
              );
              },
              ),
          ),
        );
  }
}