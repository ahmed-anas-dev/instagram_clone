import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/localstorage/localstorage.dart';
import 'package:flutter_application_1/features/addpost/viewmodel/model_cubit.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:flutter_application_1/home_screen.dart';

import 'package:flutter_application_1/splach_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  String? islog=await LocalStorage.getData("email",String);
  runApp(MyApp(isLogged: islog!=null,));
}

class MyApp extends StatelessWidget {
 final bool isLogged;
   MyApp({super.key,required this.isLogged});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => ModelCubit()),
      ],

      child: MaterialApp(
        
        theme: ThemeData.dark(),
        debugShowCheckedModeBanner: false,
        home: isLogged?HomeScreen():SplachScreen(),
      ),
    );
  }
}
