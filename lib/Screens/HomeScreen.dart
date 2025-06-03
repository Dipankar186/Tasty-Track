import 'package:flutter/material.dart';
import 'Wdgets/CategoryButtonWdget.dart';
import 'Wdgets/RestauranCardWdget.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Akash Mahapatra",
                          style: TextStyle(color: Colors.grey)),
                      Text("Dhenkanal, Odisha",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.notifications_none,
                          color: Colors.deepPurple, size: 30)),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search",
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.filter_list, color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  // image: DecorationImage(
                  //   image: AssetImage("assets/Images/adds.png"),
                  //   fit: BoxFit.cover,
                  // ),
                ),
                child: Container(
                  padding: EdgeInsets.all(16),
                  alignment: Alignment.bottomLeft,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.7),
                        Colors.transparent
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  child: Text(
                    "Breakfast Best Deals\nUp to 40% off",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CategoryButton(title: "Cakes", icon: Icons.cake),
                  CategoryButton(title: "Burgers", icon: Icons.fastfood),
                  CategoryButton(title: "Pizzas", icon: Icons.local_pizza),
                  CategoryButton(title: "Cakes", icon: Icons.cake),
                  CategoryButton(title: "Burgers", icon: Icons.fastfood),
                ],
              ),
              SizedBox(height: 20),
              Text("Restaurants Near You",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              RestaurantCard(),
              SizedBox(height: 5),
              RestaurantCard(),
              SizedBox(height: 5),
              RestaurantCard(),
              SizedBox(height: 5),
              RestaurantCard(),
              SizedBox(height: 5),
              RestaurantCard(),
              SizedBox(height: 5),
              RestaurantCard(),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   selectedItemColor: Colors.deepPurple,
      //   unselectedItemColor: Colors.grey,
      // items: [
      //   BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      //   BottomNavigationBarItem(
      //       icon: Icon(Icons.favorite_border), label: "Favorites"),
      //   BottomNavigationBarItem(
      //       icon: Icon(Icons.shopping_cart), label: "Cart"),
      //   BottomNavigationBarItem(
      //       icon: Icon(Icons.person_outline), label: "Profile"),
      // ],
      // ),
    );
  }
}
