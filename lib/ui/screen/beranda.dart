import 'package:flutter/material.dart';

class BerandaScreen extends StatelessWidget {
  BerandaScreen({super.key});

  // HERO IMAGE (Film Utama)
  final String heroImage = "assets/images/beranda/image-1.jpg";

  // Kategori Film (horizontal lists)
  final List<String> marvel = [
    "assets/images/beranda/image-1.jpg",
    "assets/images/beranda/spiderman.jpg",
    "assets/images/beranda/blackpanther.jpg",
    "assets/images/beranda/drStrange.jpg",
    "assets/images/beranda/CaptainAmericaBrave.jpg",
    "assets/images/beranda/DoctorStrange.jpg",
    "assets/images/beranda/FilmMarvel.jpg",
    "assets/images/beranda/MarvelMovieCovers.jpg",
    "assets/images/beranda/MarvelVENOM.jpg",
    "assets/images/beranda/TheAvengers.jpg",
    "assets/images/beranda/Top.jpg",
    "assets/images/beranda/Trends.jpg",
  ];

  final List<String> trending = [
    "assets/images/beranda/spiderman.jpg",
    "assets/images/beranda/drStrange.jpg",
    "assets/images/beranda/blackpanther.jpg",
    "assets/images/beranda/image-1.jpg",
    "assets/images/beranda/CaptainAmericaBrave.jpg",
    "assets/images/beranda/DoctorStrange.jpg",
    "assets/images/beranda/MarvelVENOM.jpg",
    "assets/images/beranda/TheAvengers.jpg",
    "assets/images/romance/easya.jpg",
    "assets/images/romance/lalaland.jpeg",
    "assets/images/romance/twilight.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // --------------------------------------------------
            // HERO BANNER MIRIP NETFLIX
            // --------------------------------------------------

            Stack(
              children: [
                SizedBox(
                  height: 500,
                  width: double.infinity,
                  child: Image.asset(
                    heroImage,
                    fit: BoxFit.cover,
                  ),
                ),

                // Gradient hitam dari bawah
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black,
                        ],
                      ),
                    ),
                  ),
                ),

                // TEKS & BUTTON DI HERO
                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      const Text(
                        "MARVEL STUDIOS",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(0, 2),
                              blurRadius: 6,
                              color: Colors.black87,
                            )
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 15),

                      // BUTTONS mirip Netflix
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // My List
                          Column(
                            children: const [
                              Icon(Icons.add, color: Colors.white),
                              SizedBox(height: 5),
                              Text("My List", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          const SizedBox(width: 30),

                          // PLAY BUTTON
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.play_arrow, color: Colors.black),
                                SizedBox(width: 5),
                                Text(
                                  "Play",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 30),

                          // Info Button
                          Column(
                            children: const [
                              Icon(Icons.info_outline, color: Colors.white),
                              SizedBox(height: 5),
                              Text("Info", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // --------------------------------------------------
            // SECTION: MARVEL
            // --------------------------------------------------

            buildCategory("Popular Marvel Movies", marvel),

            // --------------------------------------------------
            // SECTION: TRENDING
            // --------------------------------------------------

            buildCategory("Trending Now", trending),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // WIDGET: HORIZONTAL LIST MIRIP NETFLIX
  // ------------------------------------------------------------

  Widget buildCategory(String title, List<String> images) {
  return Padding(
    padding: const EdgeInsets.only(left: 10, bottom: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(), // glide halus seperti netflix
            itemCount: images.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTapDown: (_) {},
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOut,

                  width: 130,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    image: DecorationImage(
                      image: AssetImage(images[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
}
