import 'package:flutter/material.dart';
import 'package:my_app/screens/now_playing.dart';
import 'package:my_app/screens/playlists_screen.dart';
import 'package:my_app/screens/all_songs.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AllSongs()
    );
  }
}