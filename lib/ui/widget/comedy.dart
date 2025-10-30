import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ComedyList extends StatefulWidget {
  const ComedyList({super.key});

  @override
  State<ComedyList> createState() => _ComedyListState();
}

class _ComedyListState extends State<ComedyList> {
  List<String> images = [
    'https://preview.redd.it/new-poster-for-the-bad-guys-2-v0-6skcyw19tgbf1.jpeg?width=640&crop=smart&auto=webp&s=fd1a0039af5e1d52178c4902cdc493b84ffac21d',
    'https://i.pinimg.com/564x/de/30/3e/de303e088a29f9a334ad0c94b64b43b2.jpg',
    'https://m.media-amazon.com/images/I/71619tdimxL._AC_UF894,1000_QL80_.jpg',
    'https://i.pinimg.com/736x/d7/43/c2/d743c2a5ceed9a1f13f69155124a5652.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50,
          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
          color: Colors.pinkAccent,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Comedy Genre',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white)),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundBuilder: (BuildContext context, Set<WidgetState> states, Widget? child) {
                    return DecoratedBox(
                      decoration: BoxDecoration(
                        border: states.contains(WidgetState.hovered)
                            ? Border(bottom: BorderSide(color: Colors.white))
                            : const Border(), // essentially "no border"
                      ),
                      child: child,
                    );
                  },
                ),
                onPressed: () {},
                child: const Text('lebih',style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold,color: Colors.white),),
              ),
            ],
          ),
        ),
        CarouselSlider(items: images.map((item) => Container(
          margin: EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(image: NetworkImage(item),fit: BoxFit.cover,
            ),
          ),
        ),
        ).toList(),
          options: CarouselOptions(
            height: 350,

          ),
        ),
      ],
    );
    
  }
}

