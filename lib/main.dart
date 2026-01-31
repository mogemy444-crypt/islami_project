import 'package:flutter/material.dart';
import 'package:isalmi_project/screens/ahadeeth/ahadeeth.dart';
import 'package:isalmi_project/screens/radio/radio.dart';
import 'package:isalmi_project/screens/screenIntro/screen1.dart';
import 'package:isalmi_project/screens/sebha/sebha.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        ScreenIntro.RouteName : (_)=>ScreenIntro(),
        Ahadeeth.RouteName: (_)=>Ahadeeth(),
        Sebha.routeName: (_)=>Sebha(),
        RadioScreen.routeName:(_)=>RadioScreen()
      },
      initialRoute: ScreenIntro.RouteName,
    );
  }
}

