import 'package:belajar_getx/app/data/Models/album_model.dart';
import 'package:flutter/material.dart';

class AlbumDetailView extends StatelessWidget {
  final AlbumModel album;

  const AlbumDetailView({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Album #${album.userId}")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              album.id.toString(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              album.title.toString(),
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
                "Album ID: ${album.id}",
                style: TextStyle(color: Colors.grey),
            )
          ],
        ),
        ),
    );
  }
}