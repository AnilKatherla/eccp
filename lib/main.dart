import 'package:eccp/viewmodels/evaluation_viewmodel.dart';
import 'package:eccp/viewmodels/result_viewmodel.dart';
import 'package:eccp/views/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/login_viewmodel.dart';
import 'viewmodels/awc_viewmodel.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => AwcViewModel()),
        ChangeNotifierProvider(create: (_) => ResultViewModel()),
        ChangeNotifierProvider(create: (_) => EvaluationViewModel()),
       //  ChangeNotifierProvider(create: (_) => EvaluationViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AWC App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const LoginScreen(), // starting point
    );
  }
}
