import 'package:flutter/material.dart';

void main() {
  runApp(const mehendiApp());
}

class mehendiApp extends StatelessWidget {
  const mehendiApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MehendiMania",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.pink),
      home: mehendiappScreen(),
    );
  }
}

class mehendiappScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MehendiMania")),
      body: Container(color: Colors.deepOrange),
    );
  }
}

