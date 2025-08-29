import 'package:first_project/result_screen.dart';
import 'package:flutter/material.dart';
import 'home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
@override
  Widget build(BuildContext context)
{
  return MaterialApp(
    theme: ThemeData(
      appBarTheme: AppBarTheme(
          elevation: 10,
        centerTitle: true,
          backgroundColor: Color(0xff24263B),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        )
      ),
      scaffoldBackgroundColor: Color(0xff1C2135),
    ),
debugShowCheckedModeBanner: false,
    home: ResultScreen() ,
  );
}
}