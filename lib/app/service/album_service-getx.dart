import 'package:belajar_getx/app/data/Models/album_model.dart';
import 'package:get/get.dart';

class AlbumService extends GetConnect {
  Future<List<AlbumModel>> fetchAlbums() async {
    final Response = await get("https://jsonplaceholder.typicode.com/albums");

    if (Response.status.hasError) {
      return Future.error(Response.statusText ?? "Error fetching posts");
    }else {
      final List<dynamic> data = Response.body;
      return data.map((e) => AlbumModel.fromJson(e)).toList();
    }
  }
}