import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Dark background
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Home'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildMenuButton(
                icon: Icons.exposure_plus_1,
                label: 'Counter Page',
                onTap: () => Get.toNamed("/counter"),
              ),
              const SizedBox(height: 16),
              _buildMenuButton(
                icon: Icons.article_outlined,
                label: 'Formulir Page',
                onTap: () => Get.toNamed("/formulir"),
              ),
              const SizedBox(height: 16),
              _buildMenuButton(
                icon: Icons.post_add_outlined,
                label: 'Post Page',
                onTap: () => Get.toNamed("/post"),
              ),
              const SizedBox(height: 16),
              _buildMenuButton(
                icon: Icons.photo_album_outlined,
                label: 'Album Page',
                onTap: () => Get.toNamed("/album"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2C2C2C),
        foregroundColor: Colors.white,
        elevation: 3,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        minimumSize: const Size.fromHeight(50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
