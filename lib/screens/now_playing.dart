import 'package:flutter/material.dart';

class NowPlaying extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.equalizer, size: 30, color: Colors.white),
            Expanded(
              child: Center(
                child: Text(
                  "Now Playing",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Icon(Icons.playlist_play, size: 30, color: Colors.white),
          ],
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 30),

                  //the song album pic
                  Container(
                    height: 250,
                    width: 250,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage("assets/images/album_art.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  //album pic ends here

                  SizedBox(height: 40),

                  //Song title
                  Text(
                    "Shape Of You",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  //Artist Name
                  Text(
                    "Ed Sheeran",
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 16,
                    ),
                  ),

                  SizedBox(height: 30),

                  SizedBox(
                    width: 300,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.volume_down, size: 20, color: Colors.white),
                        Icon(Icons.favorite, size: 20, color: Colors.white),
                        Icon(Icons.info, size: 20, color: Colors.white),
                        Icon(Icons.shuffle, size: 20, color: Colors.white),
                        Icon(Icons.repeat, size: 20, color: Colors.white),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),
                  //Progress Song Bar
                  Slider(
                    value: 30,
                    min: 0,
                    max: 100,
                    onChanged: (value) {},
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.skip_previous, size: 40, color: Colors.white),
                      Icon(Icons.fast_rewind, size: 30, color: Colors.white),
                      Icon(Icons.play_circle_fill, size: 70, color: Colors.white),
                      Icon(Icons.fast_forward, size: 30, color: Colors.white),
                      Icon(Icons.skip_next, size: 40, color: Colors.white),
                    ],
                  ),

                  SizedBox(height: 100), // extra space so bottom bar doesn't overlap
                ],
              ),
            ),
          ),

          // Positioned bottom bar
          Positioned(
            bottom: 50,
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