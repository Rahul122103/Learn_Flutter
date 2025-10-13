import 'package:flutter/material.dart';
import 'package:learn_flutter/view/home_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutter Run",
      home: HomeView(),

      theme: ThemeData(primarySwatch: Colors.deepOrange),
    );
  }
}
