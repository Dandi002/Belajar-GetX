import 'package:belajar_getx/app/data/Models/post_model.dart';
import 'package:get/get.dart';

class PostService extends GetConnect {
  Future<List<PostModel>> fetchposts() async {
    final Response = await get("https://jsonplaceholder.typicode.com/posts");

    if (Response.status.hasError) {
      return Future.error(Response.statusText ?? "Error fetching posts");
    }else {
      final List<dynamic> data = Response.body;
      return data.map((e) => PostModel.fromJson(e)).toList();
    }
  }
}