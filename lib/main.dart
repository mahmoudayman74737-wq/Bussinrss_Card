import 'package:flutter/material.dart';

void main() {
  runApp(HelloWorldApp());
}

class HelloWorldApp extends StatelessWidget {
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
      // body: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,

          children: [
            
               Container(
                height: 200,
                width: 100,
                color: Colors.blue,
                child: Center(child: Text('hello World ')),
              ),
            
             Container(
                height: 60,
                width: 100,
                color: Colors.limeAccent,
                child: Center(child: Text('hello World ')),
              ),
            
            Container(
                height: 60,
                width: 100,
                color: Colors.red,
                child: Center(child: Text('hello World ')),
              ),
            
          ],
        ),
      ),
    );
  }
}
