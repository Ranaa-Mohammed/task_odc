import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_styles.dart';
import 'package:task_odc/core/helpers/custom_button_icon.dart';
import 'package:task_odc/core/helpers/custom_text_form_field.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_states.dart';
import 'package:task_odc/features/auth/presentation/views/login_view.dart';
import 'package:task_odc/features/auth/presentation/views/widgets/row_text_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BodySignupView extends StatelessWidget {
   BodySignupView({super.key});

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
                  listener: (context, state) {
                    if(state is RegisterErrorState){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(
                          state.errorMessage.toString(),
                        )),
                      );
                    }if(state is RegisterSuccessState){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(
                          'success',
                        )),
                      );
                      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => LoginView()),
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
                      'Sign Up',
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
                      SizedBox(height: 20),
                      CustomButtonIcon(
                        text: 'Sign Up',
                        onTap: () {
                          if (_globalKey.currentState!.validate()){
                            authCubit.signUp(
                              email: emailController.text,
                              password: passwordController.text,
                            );
                          } 
                          
                        },
                      ),                  
                      SizedBox(height: 15),
                      RowTextButton(
                        text: 'Already have an account?',
                        subText: 'Login.',
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginView(),),
                          (route) {
                            return false;
                          },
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