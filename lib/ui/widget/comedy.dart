import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ComedyList extends StatelessWidget {
  const ComedyList({super.key});

  final List<String> images = const [
    "assets/images/comedy/Avengers_Endgame_poster.jpg",
    "assets/images/comedy/Avengers_Infinity_War_poster.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          color: const Color(0xFF1F2937),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Action / Marvel',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'lebih',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        // Carousel
        CarouselSlider(
          items: images
              .map(
                (item) => Container(
                  margin: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage(item),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              )
              .toList(),
          options: CarouselOptions(
            height: 250,
            autoPlay: true,
            enlargeCenterPage: true,
          ),
        ),
      ],
    );
  }
}
