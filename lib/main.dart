import 'package:connect_firebase_with_flutter_app/features/auth/view/signup/view.dart';
import 'package:connect_firebase_with_flutter_app/features/home/controller/home_cubit.dart';
import 'package:connect_firebase_with_flutter_app/features/home/view/add_student_screen.dart';
import 'package:connect_firebase_with_flutter_app/features/home/view/view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
        ),
        home: const SignUpScreen(),
      ),
    );
  }
}
