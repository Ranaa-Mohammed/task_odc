import 'package:task_odc/features/auth/data/models/tokens_model.dart';

class UserModel {

 // final int id;
  final String email;
  final String message;
  final TokensModel? tokens;
  final String name;
  final String phone;
  final int country;
  final  int location;

  UserModel({ required this.email, required this.message, required this.tokens, required this.name, required this.phone, required this.country, required this.location}); 



  factory UserModel.fromJson(Map<String, dynamic> json){
    return UserModel(
      //id: json['user']['id'],
       email: json['user']?['email'] ?? '', 
       message: json['message'] ?? '',
        tokens: json['tokens'] != null ? TokensModel.fromJson(json['tokens']) : null,
        country: json['user']['country']['id'] ?? 0,
        location: json['user']['location']['id'] ?? 0,
        name: json['user']['full_name'] ?? '',
        phone: json['user']['phone'] ?? '',
        );
  }
}



