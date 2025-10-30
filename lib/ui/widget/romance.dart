import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class RomanceList extends StatefulWidget {
  const RomanceList({super.key});

  @override
  State<RomanceList> createState() => _RomanceListState();
}

class _RomanceListState extends State<RomanceList> {
  List<String> images = [
    'https://resizing.flixster.com/FistcMrhfiuR9CUul2neTbQrqdw=/fit-in/705x460/v2/https://resizing.flixster.com/-XZAfHZM39UwaGJIFWKAE8fS0ak=/v3/t/assets/p27270429_v_h9_ab.jpg',
    'https://m.media-amazon.com/images/M/MV5BNDMwNjAzNzYwOF5BMl5BanBnXkFtZTcwMDY5NzcyMw@@._V1_.jpg',
    'https://image.tmdb.org/t/p/original/eBqxmEgzZ1EJiWfsRjM6zkCIYsE.jpg',
    'https://www.vintagemovieposters.co.uk/wp-content/uploads/2020/09/IMG_9546-scaled.jpeg',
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
              Text('Romance Genre',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white)),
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

