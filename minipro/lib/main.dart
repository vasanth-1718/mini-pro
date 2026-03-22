import 'package:flutter/material.dart';
import 'package:minipro/pages/auth/login.dart';
import 'package:minipro/pages/auth/signup.dart';
import 'package:minipro/pages/mainflow/attPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/loginPage': (context) => Login(),
        '/signUpPage': (context) => Signup(),
        '/attPage': (context) => Attpage()
      },
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/loginPage',
    );
  }
}
