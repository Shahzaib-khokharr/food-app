import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Root App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FoodHomeScreen(),
    );
  }
}

// Home Screen
class FoodHomeScreen extends StatelessWidget {
  const FoodHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("Food App 🍔"),
        actions: const [
          Padding(
            padding: EdgeInsets.all(10),
            child: Icon(Icons.notifications),
          )
        ],
      ),

      body: Column(
        children: [

          // 🔍 Search Bar
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search food...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 🍟 Categories
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                CategoryItem("🍔 Burger"),
                CategoryItem("🌯 Shawarma"),
                CategoryItem("🍕 Pizza"),
                CategoryItem("🥤 Drinks"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 🍽 Food List
          Expanded(
            child: ListView(
              children: const [
                FoodCard(
                  name: "Zinger Burger",
                  price: "Rs 500",
                  image:
                      "https://images.unsplash.com/photo-1550547660-d9450f859349",
                ),
                FoodCard(
                  name: "Chicken Shawarma",
                  price: "Rs 300",
                  image:
                      "https://images.unsplash.com/photo-1604908176997-431e7c8a6f5c",
                ),
                FoodCard(
                  name: "Pizza",
                  price: "Rs 1200",
                  image:
                      "https://images.unsplash.com/photo-1548365328-9f547fb0953d",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 🍟 Category Widget
class CategoryItem extends StatelessWidget {
  final String title;

  const CategoryItem(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

// 🍔 Food Card
class FoodCard extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const FoodCard({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            blurRadius: 5,
            color: Colors.black12,
          )
        ],
      ),
      child: Row(
        children: [

          // Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              bottomLeft: Radius.circular(15),
            ),
            child: Image.network(
              image,
              height: 100,
              width: 100,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 10),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(price),
              ],
            ),
          ),

          // Add Button
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_circle, color: Colors.orange),
          ),
        ],
      ),
    );
  }
}