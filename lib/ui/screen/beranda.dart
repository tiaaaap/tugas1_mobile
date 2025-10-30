import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tugas1_mobile/ui/widget/comedy.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:tugas1_mobile/ui/widget/romance.dart';

class beranda extends StatefulWidget {
  const beranda({super.key});

  @override
  State<beranda> createState() => _beranda();
}

class _beranda extends State<beranda> {
  @override
  Widget build(BuildContext context) {
        List<Container> _cards = [
          Container(
            alignment: Alignment.center,
            width: 500,
            height: double.maxFinite,
            child: Image (
              image: CachedNetworkImageProvider(
                  'https://m.media-amazon.com/images/I/51kO0GWyCIL._AC_UF894,1000_QL80_.jpg'),
            ),
          ),
          Container(
            alignment: Alignment.center,
            child: Image (
              image: CachedNetworkImageProvider(
                  'https://images.moviesanywhere.com/351b7c20e7a9c915e9750571bde15c78/3e27587f-f528-4e37-82d4-48a46a23e210.jpg'),
            ),
          ),
          Container(
            alignment: Alignment.center,
            child: Image (
              image: CachedNetworkImageProvider(
                  'https://m.media-amazon.com/images/M/MV5BZDhhYzIxMDEtZmNlMi00YjBiLTg5OGYtMDRkMjRkYjA3OTRhXkEyXkFqcGc@._V1_.jpg'),
            ),
          )
        ];
    return SafeArea(
    child: SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 60,
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            color: Colors.pink,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Playing',style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.white,)),
              ],
            ),
          ),
          Container(height: 350, color: Colors.pink[100], child: CardSwiper(cardBuilder:
              (context, index, horizontalOffsetPercentage, VerticalOffsetPersentage) => _cards[index],
              cardsCount:
              _cards.length),),
          ComedyList(),
          RomanceList(),

        ],
      ),
      )
    );
  }
}
