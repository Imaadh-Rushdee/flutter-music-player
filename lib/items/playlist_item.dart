import 'package:flutter/material.dart';

class PlaylistItem extends StatelessWidget {
  final String playlistName;

  const PlaylistItem({
    super.key,
    required this.playlistName,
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
          Icon(Icons.drag_handle, size: 20, color: Colors.white),
          SizedBox(width: 30),
          Expanded(
            child: Text(
              playlistName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 50),
          Icon(Icons.playlist_remove, size: 20, color: Colors.white),
        ],
      ),
    );
  }
}