import 'package:task_odc/core/constants/api_endpoints.dart';
import 'package:task_odc/core/di/service_lcator.dart';
import 'package:task_odc/core/network/api_error.dart';
import 'package:task_odc/core/network/api_service.dart';
import 'package:task_odc/features/auth/data/models/user_model.dart';
import 'package:dartz/dartz.dart';
import 'package:task_odc/features/auth/data/repos/base_auth_repo.dart';
import 'package:dio/dio.dart';

class AuthRepoImpl implements BaseAuthRepo{
  
  final _apiService = getIt<ApiService>();
  
  @override
  Future<Either<Failure, UserModel>> signUp ({required String email, required String password,
   required int location_id, required int country_id, required String full_name, required String phone}) async{
   try{
     final response = await _apiService.post(
      endPoint: endPointRegister, 
      data: {
        'email' : email,
        'password' : password,
        'location_id' : location_id,
        'country_id' : country_id,
        'full_name' : full_name,
        'phone' : phone
      },
      );
     UserModel userModel = UserModel.fromJson(response);
      return right(userModel);
   }catch(e){
    if(e is DioException){
         return Left(ServerFailure.fromDioException(e));
       }
       return left(ServerFailure(e.toString()));
     }
   }
     



      @override
  Future<Either<Failure, UserModel>> login ({required String email, required String password}) async{
   try{
     final response = await _apiService.post(
      endPoint: endPointLogin, 
      data: {
        'email' : email,
        'password' : password,
      },
      );
     UserModel userModel = UserModel.fromJson(response);
      return right(userModel);
   }catch(e){
    if(e is DioException){
         return Left(ServerFailure.fromDioException(e));
       }
       return left(ServerFailure(e.toString()));
     }
   }
   
     @override
     Future<Either<Failure, Map<String, dynamic>>> forgotPassword(String email) async{
    try{
     final response = await _apiService.post(
      endPoint: endPointForgotPassword, 
      data: {
        'email' : email,
      },
      );
      return right(response);
   }catch(e){
    if(e is DioException){
         return Left(ServerFailure.fromDioException(e));
       }
       return left(ServerFailure(e.toString()));
     }
     }
     
       @override
       Future<Either<Failure, String>> resetPassword({
        required String reset_token,
         required String password, 
         required String code,
          required String confirm_password
          }) async{
         try{
     final response = await _apiService.post(
      endPoint: endPointResetPassword, 
      data: {
        'reset_token' : reset_token,
        'password' : password,
        'code' : code,
        'confirm_password' : confirm_password,
      },
      );
      return right(response['message']);
   }catch(e){
    if(e is DioException){
         return Left(ServerFailure.fromDioException(e));
       }
       return left(ServerFailure(e.toString()));
     }
     }
       }
   
     
  




