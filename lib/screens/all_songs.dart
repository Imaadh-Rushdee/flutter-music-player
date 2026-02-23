import 'package:flutter/material.dart';
import 'package:my_app/items/song_item.dart';

class AllSongs extends StatelessWidget {
  final String totalSongs = "500";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Songs",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SizedBox(height: 20),
          Column(
            children: [
              // Top fixed area with total songs + shuffle button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Row(
                  children: [
                    Text(
                      "$totalSongs songs",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 230),
                    Icon(Icons.shuffle, color: Colors.white, size: 20),
                    SizedBox(width: 20),
                    Icon(Icons.sort, color: Colors.white, size: 20),
                  ],
                ),
              ),

              // Scrollable song list
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      SongItem(
                        song_name: "Shape Of You",
                        artist: "Ed Sheeran",
                        time: "2:50",
                        albumImage: "assets/images/album_art.jpg",
                      ),
                      SongItem(
                        song_name: "Blinding Lights",
                        artist: "The Weeknd",
                        time: "3:20",
                        albumImage: "assets/images/album_art.jpg",
                      ),
                      SongItem(
                        song_name: "Levitating",
                        artist: "Dua Lipa",
                        time: "3:10",
                        albumImage: "assets/images/album_art.jpg",
                      ),
                      // add more SongItems here...
                      SizedBox(height: 100), // prevent last song from being hidden by bottom bar
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom bar
          Positioned(
            bottom: 60,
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