import 'package:flutter/material.dart';
import 'package:places/screen/placedetails.dart';
import 'package:places/screen/placelist.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Placelist(),routes: {"details":(context)=>Placedetails()},debugShowCheckedModeBanner: false,
     
    );
  }
}
