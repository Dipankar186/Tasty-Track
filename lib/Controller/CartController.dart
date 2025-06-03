import 'package:get/get.dart';

class CartItem {
  final String name;
  final double price;
  final String image;
  RxInt quantity;

  CartItem(
      {required this.name,
      required this.price,
      required this.image,
      required int quantity})
      : quantity = quantity.obs;
}

class CartController extends GetxController {
  var items = <CartItem>[
    CartItem(
        name: 'paneer Kadai',
        price: 25.00,
        image: 'assets/Images/paneerKadai.png',
        quantity: 1),
    CartItem(
        name: 'Cream Chicken',
        price: 12.99,
        image: 'assets/Images/creamChiken.png',
        quantity: 3),
    CartItem(
        name: 'Fried Fish',
        price: 15.00,
        image: 'assets/Images/friedfish.png',
        quantity: 1),
    CartItem(
        name: 'paneer Kadai',
        price: 25.00,
        image: 'assets/Images/paneerKadai.png',
        quantity: 1),
    CartItem(
        name: 'masala fried fish',
        price: 20.00,
        image: 'assets/Images/masalafriedfish.png',
        quantity: 1),
    CartItem(
        name: 'paneer butter masala',
        price: 10.99,
        image: 'assets/Images/paneerbuttermasala.png',
        quantity: 1),
    CartItem(
        name: 'paneer Kadai',
        price: 25.00,
        image: 'assets/Images/paneerKadai.png',
        quantity: 1),
  ].obs;

  void increaseQuantity(int index) => items[index].quantity++;
  void decreaseQuantity(int index) {
    if (items[index].quantity > 1) {
      items[index].quantity--;
    }
  }

  int get totalItems => items.length;
}
