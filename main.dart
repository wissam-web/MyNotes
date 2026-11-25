import 'package:flutter/material.dart';

void main() {
  runApp(MyNotesApp());
}

class MyNotesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('MyNotes'),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Text(
            'Welcome to MyNotes!',
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
