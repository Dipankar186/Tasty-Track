import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RestaurantCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/Images/img.png',
                width: 80, height: 80, fit: BoxFit.cover),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("The Steak House",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Steak, BBQ, Grilled", style: TextStyle(color: Colors.grey)),
            ],
          ),
          Spacer(),
          Icon(Icons.favorite_border, color: Colors.red),
        ],
      ),
    );
  }
}
