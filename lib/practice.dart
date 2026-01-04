import 'package:flutter/material.dart';

void main() {
  runApp(const MehendiApp());
}

class MehendiApp extends StatelessWidget {
  const MehendiApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MehendiMania",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.cyan),
      home: mehendiappScreen(),
    );
  }
}

class mehendiappScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Travel Wishdom')),

      body: Center(
        child: Container(
          width: 300,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'Enter your Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),

                  suffixIcon: IconButton(
                    icon: Icon(
                      Icons.remove_red_eye,
                      color: Colors.purple.shade200,
                    ),
                    onPressed: () {},
                  ),
                ),
              ),
              Container(height: 7),

              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                  hintText: 'Enter your password',
                  suffixIcon: IconButton(
                    icon: Icon(Icons.lock, color: Colors.purple.shade200),
                    onPressed: () {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
