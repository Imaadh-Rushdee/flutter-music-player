import 'package:flutter/material.dart';
import 'package:my_app/screens/now_playing.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NowPlaying(),
    );
  }
}