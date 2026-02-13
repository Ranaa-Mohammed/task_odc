import 'package:flutter/material.dart';
import 'package:task_odc/core/di/service_lcator.dart';
import 'package:task_odc/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:task_odc/features/auth/presentation/views/login_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
 ServiceLocator().setUpService();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
                create: (context) => getIt<AuthCubit>(),

      child: MaterialApp(
         debugShowCheckedModeBanner: false,
        home: LoginView(),
      ),
    );
  }
}
