import 'package:task_odc/core/network/api_error.dart';
import 'package:task_odc/features/auth/data/models/user_model.dart';
import 'package:dartz/dartz.dart';

abstract class BaseAuthRepo {

  Future<Either<Failure, UserModel>> signUp({required String email, required String password,
   required int location_id, required int country_id, required String full_name, required String phone});
    Future<Either<Failure, UserModel>> login({required String email, required String password});
        Future<Either<Failure, Map<String, dynamic>>> forgotPassword(String email);
            Future<Either<Failure, String>> resetPassword({required String reset_token, required String password, required String code, required String confirm_password});



}