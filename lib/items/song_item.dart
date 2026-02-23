import 'package:flutter/material.dart';

class SongItem extends StatelessWidget {
  final String song_name;
  final String artist;
  final String time;
  final String albumImage;

  const SongItem({
    super.key,
    required this.song_name,
    required this.artist,
    required this.time,
    required this.albumImage,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 50,
      margin: EdgeInsets.symmetric(vertical: 3),
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(albumImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // keeps text aligned to the left
              mainAxisAlignment: MainAxisAlignment.center, // vertically center in available space
              children: [
                Text(
                  song_name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  artist,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 50),
          Text(
            time,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          SizedBox(width: 10),
          Icon(Icons.more_horiz, size: 20, color: Colors.white),
        ],
      ),
    );
  }
}