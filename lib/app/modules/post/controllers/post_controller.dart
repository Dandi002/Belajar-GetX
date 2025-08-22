import 'package:belajar_getx/app/data/Models/post_model.dart';
import 'package:belajar_getx/app/service/post_service-getx.dart';
import 'package:get/get.dart';

class PostController extends GetxController {
  var posts = <PostModel>[].obs;
  var isLoading = true.obs;

  final PostService _service = PostService();

  @override
  void onInit() {
    super.onInit();
    getPosts();
  }

  void getPosts() async {
    try {
      isLoading(true);
      var result = await _service.fetchposts();
      posts.assignAll(result);
    }catch(e) {
      Get.snackbar(
        "Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
