import 'package:flutter/material.dart';
import 'package:textinput_provider/textinput_provider.dart';
import 'package:textinput_provider/textinput_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
       @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(

    create: (context) => TextinputProvider(),
      child: MaterialApp(
        home: TextScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}