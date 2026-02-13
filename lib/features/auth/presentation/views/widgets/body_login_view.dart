import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/core/constants/app_styles.dart';
import 'package:task_odc/core/helpers/custom_button_icon.dart';
import 'package:task_odc/core/helpers/custom_text_form_field.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_states.dart';
import 'package:task_odc/features/auth/presentation/views/reset_password_view.dart';
import 'package:task_odc/features/auth/presentation/views/signup_view.dart';
import 'package:task_odc/features/auth/presentation/views/widgets/row_text_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_odc/features/home.dart';

class BodyLoginView extends StatelessWidget {
  
   BodyLoginView({super.key});

    final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
      final TextEditingController emailController = .new();

  final TextEditingController passwordController = .new();


  @override
  Widget build(BuildContext context) {
    return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Form(
              key: _globalKey,
              child: SingleChildScrollView(
                child: BlocConsumer<AuthCubit, AuthStates>(
                  buildWhen: (previous, current) => 
                  current is LoginSuccessState ||
                  current is LoginLoadingState ||
                  current is LoginErrorState ||
                  current is VisiblePasswordState,
                  listener: (context, state) {
                    if(state is LoginSuccessState){
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Home(),),
                      (route) => false,
                      );
                    }if(state is LoginErrorState){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(
                          state.errorMessage,
                        )),
                      );
                    }
                  },
                  builder: (context, state) {
                       final authCubit = context.read<AuthCubit>(); 
                    return Column(
                    crossAxisAlignment: .start,
                    children: [
                     SizedBox(height: 140,),
                     Text(
                      'Login',
                      style: AppStyles.textStyle28,
                     ),
                     SizedBox(height: 40,),
                      CustomTextFormField(
                        controller: emailController,
                        prefixIcon: Icons.email,
                        text: 'Email',
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 10),
                      CustomTextFormField(
                        controller: passwordController,
                        prefixIcon: Icons.password,
                        text: 'Password',
                        textInputAction: TextInputAction.done,
                        textInputType: TextInputType.visiblePassword,
                        suffixIcon: authCubit.isVisiblePassword
                            ? Icons.remove_red_eye
                            : Icons.visibility_off,
                        onPressed: () {
                          authCubit.visiblePasswordFunction();
                        },
                        obscureText: authCubit.isVisiblePassword,
                      ),
                       Align(
                        alignment: Alignment.centerRight,
                         child: TextButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) =>
                              BlocProvider.value(
                      value: authCubit,
                      child: ResetPasswordView(),
                    ),
                               ),
                               );
                            },
                            child: Text(
                              'Forgot Password',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.primaryColor.withOpacity(0.4),
                              ),
                            ),
                          ),
                       ),
                      SizedBox(height: 20),
                      CustomButtonIcon(
                        text: 'Login',
                        onTap: () {
                          if (_globalKey.currentState!.validate()) {
                          authCubit.login(
                            email: emailController.text,
                            password: passwordController.text,
                          );
                          }                          
                        },
                      ),                  
                      SizedBox(height: 15),
                      RowTextButton(
                        text: 'Don\'t have an account?',
                        subText: 'Sign Up.',
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => SignupView(),),
                          (route) => false,
                          );
                        },
                      ),
                       
                    ],
                  );
                  },
                ),
              ),
            ),
          );
  }
}