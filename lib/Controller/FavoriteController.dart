import 'package:get/get.dart';

class FavoriteController extends GetxController {
  var favoriteRestaurants = <Map<String, String>>[
    {
      'name': 'paneer Kadai',
      'description': 'Steak',
      'image':
          'assets/Images/paneerKadai.png', // Replace with actual image or asset
    },
    {
      'name': 'Cream Chicken',
      'description': 'Cheesy, Italian',
      'image': 'assets/Images/creamChiken.png',
    },
    {
      'name': 'Pizza ',
      'description': 'Cheesy, Italian',
      'image': 'assets/Images/pizza.jpg',
    },
    {
      'name': 'Fried Fish',
      'description': 'Cheesy, Italian',
      'image': 'assets/Images/friedfish.png',
    },
    {
      'name': 'masala fried fish',
      'description': 'Cheesy, Italian',
      'image': 'assets/Images/masalafriedfish.png',
    },
  ].obs;

  void removeFavorite(int index) {
    favoriteRestaurants.removeAt(index);
  }
}
