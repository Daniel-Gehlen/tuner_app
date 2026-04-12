// Created by Daniel Gehlen, email: danielgehlentech@gmail.com
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tuner_app/presentation/pages/tuner_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Afinador de Violão',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.greenAccent,
        useMaterial3: true,
      ),
      home: const TunerPage(),
    );
  }
}
