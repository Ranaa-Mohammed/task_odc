import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';
import 'package:task_odc/core/helpers/custom_button_icon.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_states.dart';
import 'package:task_odc/features/auth/presentation/views/login_view.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
              backgroundColor: AppColors.whiteColor.withOpacity(0.9),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 250,),
            BlocConsumer<AuthCubit, AuthStates>(
              builder: (context, state) =>  CustomButtonIcon(
                text: 'log out',
                onTap: () {
                       context.read<AuthCubit>().logout();
              
                },
                ),
                listener: (context, state) {
                  if (state is LogOutState) {
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginView(),),
                        (route) => false,
                        );
            }
                },
            ),
        
              
          
            ],
            ),
      ),
    );
  }
}
