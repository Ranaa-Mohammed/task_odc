import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_odc/core/di/service_lcator.dart';
import 'package:task_odc/features/auth/data/repos/base_auth_repo.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_states.dart';
import 'package:task_odc/main.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthCubit extends Cubit<AuthStates>{

  AuthCubit() : super(InitAuthState());



    final _baseAuthRepo = getIt<BaseAuthRepo>();




  Future<void> login ({required String email,required String password}) async{
    emit(LoginLoadingState());
   final user = await _baseAuthRepo.login(
      email: email,
       password: password,
       );

       user.fold(
        (error) => emit(LoginErrorState(errorMessage: error.errorMessage)),
         (result) => emit(LoginSuccessState(userModel: result)),
        );
  }


  Future<void> signUp ({required String email,required String password}) async{
    emit(LoginLoadingState());
   final user = await _baseAuthRepo.signUp(
      email: email,
       password: password,
       country_id: 1,
       location_id: 6,
       full_name: 'rana mohamed e',
       phone: '0123457890',
       );

       user.fold(
        (error) => emit(LoginErrorState(errorMessage: error.errorMessage)),
         (result) => emit(LoginSuccessState(userModel: result)),
        );
  }



    bool isVisiblePassword = true;
  void visiblePasswordFunction (){
    isVisiblePassword = !isVisiblePassword;
    emit(VisiblePasswordState());
  }




  Future<void> forgotPassword(String email) async{
    emit(ForgotPasswordLoadingState());
      final result = await _baseAuthRepo.forgotPassword(
      email
      );
      result.fold(
       (error) => emit(ForgotPasswordErrorState(errorMessage: error.errorMessage)),
         (success) {
          final String token = success['reset_token'].toString();
          emit(ForgotPasswordSuccessState(message: success.toString(), token: token));
         },
        );
    
  }

  Future<void> resetPassword({
    required String reset_token,
         required String code,
  }) async{

   emit(ResetPasswordLoadingState());
      final result = await _baseAuthRepo.resetPassword(
      confirm_password: 'password',
      code: code,
      password: 'password',
      reset_token: reset_token,
      );
      result.fold(
       (error) => emit(ResetPasswordErrorState(errorMessage: error.errorMessage)),
         (result) => emit(ResetPasswordSuccessState(message: result)),
        );


  }




Future<void> logout() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();

  emit(LogOutState());
}


}