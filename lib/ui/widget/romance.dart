import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class RomanceList extends StatefulWidget {
  const RomanceList({super.key});

  @override
  State<RomanceList> createState() => _RomanceListState();
}

class _RomanceListState extends State<RomanceList> {
  List<String> images = [
    "assets/images/romance/easya.jpg",
    "assets/images/romance/lalaland.jpeg",
    "assets/images/romance/twilight.jpg"
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50,
          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
          color: const Color(0xFF1F2937),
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
            image: DecorationImage(image: AssetImage(item),fit: BoxFit.cover,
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

