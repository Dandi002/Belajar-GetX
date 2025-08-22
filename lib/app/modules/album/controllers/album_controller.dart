import 'package:belajar_getx/app/data/Models/album_model.dart';
import 'package:belajar_getx/app/service/album_service-getx.dart';
import 'package:get/get.dart';

class AlbumController extends GetxController {
  var albums = <AlbumModel>[].obs;
  var isLoading = true.obs;

  final AlbumService _service = AlbumService();

  @override
  void onInit() {
    super.onInit();
    getAlbums();
  }

  void getAlbums() async {
    try {
      isLoading(true);
      var result = await _service.fetchAlbums();
      albums.assignAll(result);
    }catch(e) {
      Get.snackbar(
        "Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
