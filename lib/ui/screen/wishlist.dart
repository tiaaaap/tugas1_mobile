import 'package:flutter/material.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  final List<Map<String, String>> wishlistData = const [
    {
      "title": "Avengers Endgame",
      "img": "assets/images/wishlist/image-1.webp"
    },
    {
      "title": "Spider-Man: No Way Home",
      "img": "assets/images/wishlist/image-2.webp"
    },
    {
      "title": "Iron Man",
      "img": "assets/images/wishlist/image-3.webp"
    },
    {
      "title": "Black Panther",
      "img": "assets/images/wishlist/image-4.webp"
    },
    {
      "title": "Doctor Strange",
      "img": "assets/images/wishlist/image-5.webp"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1F),
      appBar: AppBar(
        title: const Text("Wishlist"),
        backgroundColor: const Color(0xFF11182C),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: wishlistData.length,
        itemBuilder: (context, index) {
          final item = wishlistData[index];
          return Card(
            color: const Color(0xFF11182C),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  item['img']!,
                  width: 60,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                item['title']!,
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              trailing:
                  const Icon(Icons.favorite, color: Color(0xFF3D7BFF)),
            ),
          );
        },
      ),
    );
  }
}