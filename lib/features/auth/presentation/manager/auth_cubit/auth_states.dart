import 'package:task_odc/features/auth/data/models/user_model.dart';

abstract class AuthStates {}

class InitAuthState extends AuthStates {}


class LoginSuccessState extends AuthStates {
  final UserModel userModel;

  LoginSuccessState({required this.userModel});
}
class LoginLoadingState extends AuthStates {}
class LoginErrorState extends AuthStates {
  final String errorMessage;

  LoginErrorState({required this.errorMessage});
}


class RegisterSuccessState extends AuthStates {
  final UserModel userModel;

  RegisterSuccessState({required this.userModel});
}
class RegisterLoadingState extends AuthStates {}
class RegisterErrorState extends AuthStates {
  final String errorMessage;

  RegisterErrorState({required this.errorMessage});
}


class VisiblePasswordState extends AuthStates {}



class ForgotPasswordSuccessState extends AuthStates {
  final String message;
  final String token;

  ForgotPasswordSuccessState({required this.message, required this.token});
}
class ForgotPasswordLoadingState extends AuthStates {}
class ForgotPasswordErrorState extends AuthStates {
  final String errorMessage;

  ForgotPasswordErrorState({required this.errorMessage});
}



class ResetPasswordSuccessState extends AuthStates {
  final String message;

  ResetPasswordSuccessState({required this.message});
}
class ResetPasswordLoadingState extends AuthStates {}
class ResetPasswordErrorState extends AuthStates {
  final String errorMessage;

  ResetPasswordErrorState({required this.errorMessage});
}


class LogOutState extends AuthStates {}
