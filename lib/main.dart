import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MovieApp());
}

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie Layout Exercise',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const MovieHomePage(),
    );
  }
}

class MovieHomePage extends StatelessWidget {
  const MovieHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Ganti link banner dengan URL yang valid
    final bannerImages = [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQB_F2kdBmZoQTUDK_6fEAnvnnmj0H69cxUPw&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYn2E30UdVSBgcXH_xIPxm6-V2f2tNiRS3Yg&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOTPmKCoq3yDPgMsgja1vv11yXwmOZOGHNeA&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7TuHSlUElAv6o35tUYCmHDnN0Lg23_w60yg&s',
    ];

    // ✅ Ganti thumbnail film dengan URL valid
    final movieThumbnails = [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYwNT9bi8GaCwWNmuIZ3GEhXOsr0zsMkvcqA&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqZrv6sTj9eelQZHTHXi0oF3h-8qMD2kSEEQ&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3roypiFn-88ycQsR4pe6beGDYSeeg674Piw&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCul2HRcMQFdXFmRujpug0vDP6BViF52ktag&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRB9WabiBZhOxZvRFLX_jVc4mwovR9egrvctg&s',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Now Playing"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === Carousel Banner ===
            CarouselSlider(
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.9,
              ),
              items: bannerImages.map((url) {
                return Builder(
                  builder: (BuildContext context) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        url,
                        fit: BoxFit.cover,
                        width: MediaQuery.of(context).size.width,
                      ),
                    );
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            // === Section: Trending ===
            const SectionHeader(title: "Trending"),
            MovieListRow(movieThumbnails: movieThumbnails),

            // === Section: Popular ===
            const SectionHeader(title: "Popular"),
            MovieListRow(movieThumbnails: movieThumbnails),

            // === Section: Top Rated ===
            const SectionHeader(title: "Top Rated"),
            MovieListRow(movieThumbnails: movieThumbnails),

            const SizedBox(height: 20),
            const Center(
              child: Text(
                "© 2025 Naufal Eka Layout Exercise",
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ======================
// WIDGETS PEMBANTU
// ======================

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Text("More",
              style: TextStyle(fontSize: 14, color: Colors.redAccent)),
        ],
      ),
    );
  }
}

class MovieListRow extends StatelessWidget {
  final List<String> movieThumbnails;
  const MovieListRow({super.key, required this.movieThumbnails});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movieThumbnails.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            width: 120,
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    movieThumbnails[index],
                    fit: BoxFit.cover,
                    height: 150,
                    width: 120,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Movie",
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
