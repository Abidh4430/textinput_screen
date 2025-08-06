import 'package:flutter/material.dart';
import 'package:textinput_provider/textinput_provider.dart';
import 'package:provider/provider.dart';


class TextScreen extends StatefulWidget{
  @override
  State<TextScreen> createState() => _TextInputScreenState();
}


class _TextInputScreenState extends State<TextScreen> {

  String text = '';

  void changeText(String val){
    setState(() {
      text=val;
    });
  }
@override
Widget build(BuildContext context) {
   final textinputprovider = Provider.of<TextinputProvider>(context);
  return Scaffold(
    appBar: AppBar(
      title: Text("Text input example"),
      backgroundColor: Colors.red,
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 50,
            width: 300,
            child: TextField(
              onChanged: changeText,
              decoration: InputDecoration(
                labelText: "Enter Text", 
                border: OutlineInputBorder(),
                  ),
            ),
          ),
          SizedBox(height: 15),
          Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
          ElevatedButton(
          onPressed: () {
         Navigator.pop(context);
        },
        child: Center(child: Text("Add")),
        ),
          SizedBox(height: 20),
          Text("You typed: $text"),
        ],
      ),
    ]),
    ),
  );
}
}