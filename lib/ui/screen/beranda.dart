import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:tugas1_mobile/ui/widget/comedy.dart';
import 'package:tugas1_mobile/ui/widget/romance.dart';

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaState();
}

class _BerandaState extends State<BerandaScreen> {
  // PLAYING - poster film Marvel
  final List<String> playingImages = [
    "assets/images/beranda/image-1.jpg", // Avengers Endgame
    "assets/images/beranda/spiderman.jpg", // Spider-Man: No Way Home
    "assets/images/beranda/blackpanther.jpg", // Black Panther
    "assets/images/beranda/drStrange.jpg", // Doctor Strange
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // HEADER
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              color: const Color.fromARGB(255, 20, 20, 20),
              child: const Center(
                child: Text(
                  'Playing',
                  style: TextStyle(
                    fontSize: 45,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // CARD SWIPER
            Container(
              height: 350,
              color: const Color.fromARGB(255, 24, 24, 24),
              child: CardSwiper(
                cardBuilder: (context, index, hOffset, vOffset) {
                  return Image.asset(
                    playingImages[index],
                    fit: BoxFit.cover,
                  );
                },
                cardsCount: playingImages.length,
              ),
            ),

            // LIST KOMEDI
            const ComedyList(),

            // LIST ROMANCE
            const RomanceList(),
          ],
        ),
      ),
    );
  }
}
