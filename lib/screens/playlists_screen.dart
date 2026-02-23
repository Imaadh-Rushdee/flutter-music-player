import 'package:flutter/material.dart';
import 'package:my_app/items/playlist_item.dart';

class PlaylistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Playlists",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListView(
              children: [
                SizedBox(height: 10),
                PlaylistItem(playlistName: "Happy Mode"),
                PlaylistItem(playlistName: "Sad Vibe"),
                PlaylistItem(playlistName: "Party"),
                PlaylistItem(playlistName: "Family Trip"),
              ],
            ),
          ),
          Positioned(
            bottom: 60, // some padding from bottom
            left: 20,
            right: 20,
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.search, size: 30, color: Colors.white),
                  Icon(Icons.playlist_add_check, size: 30, color: Colors.white),
                  Icon(Icons.play_circle, size: 30, color: Colors.white),
                  Icon(Icons.music_note, size: 30, color: Colors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}