import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/FavoriteController.dart';

class FavoriteScreen extends StatelessWidget {
  final FavoriteController controller = Get.put(FavoriteController());

  FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title:
            const Text('Your Favorites', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Obx(() {
        if (controller.favoriteRestaurants.isEmpty) {
          return const Center(child: Text('No favorites yet.'));
        }

        return ListView.builder(
          itemCount: controller.favoriteRestaurants.length,
          padding: const EdgeInsets.all(16),
          itemBuilder: (context, index) {
            final item = controller.favoriteRestaurants[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    item['image']!,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(item['name'] ?? '',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(item['description'] ?? '',
                    style: const TextStyle(color: Colors.grey)),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () => controller.removeFavorite(index),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
