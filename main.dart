import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> nowPlayingItems = const [
    {
      'title': 'Deadpool & Wolverine',
      'subtitle': 'Film pahlawan super, Laga, Komedi, Petualangan',
      'imageUrl':
          'https://i.pinimg.com/1200x/86/f2/f5/86f2f5b005f0db8c96e12020b7aaaa99.jpg',
    },
    {
      'title': 'Inside Out 2',
      'subtitle': 'Animasi, Komedi, Drama, Film Keluarga, Petualangan',
      'imageUrl':
          'https://i.pinimg.com/1200x/01/7f/ac/017face5d7a3bc27baede7c0bbb09217.jpg',
    },
    {
      'title': 'A Quiet Place: Day One',
      'subtitle': 'Horor, Fiksi Ilmiah, Ketegangan, Drama',
      'imageUrl':
          'https://i.pinimg.com/736x/71/2c/31/712c31abdc77e276d3cefa270f128901.jpg',
    },
  ];

  // URL untuk list horizontal
  final List<String> trendingImages = [
    'https://i.pinimg.com/736x/87/b7/40/87b740930e03bb741924f6215fdda587.jpg', // Elio
    'https://i.pinimg.com/736x/59/ff/30/59ff30bc699d1fb7ed139e929d03d608.jpg', // Luca
    'https://i.pinimg.com/1200x/44/b9/af/44b9af5807b81a600a4f98ae478d173a.jpg', // Turning Red
    'https://i.pinimg.com/736x/11/1b/04/111b043d3743d8ef8dab2ec157b7b6e0.jpg', // Soul
  ];

  final List<String> portraitImages = [
    'https://i.pinimg.com/736x/cd/3c/d0/cd3cd09daff26735e7fa916883af92b5.jpg', // Atlas
    'https://i.pinimg.com/1200x/59/55/db/5955dbe6f0cd18e4a01962861e09394f.jpg', // Fallout
    'https://i.pinimg.com/736x/1a/12/e4/1a12e43e9f2083ffca2174bdaeaa2968.jpg', //Dune 2
    'https://i.pinimg.com/1200x/1a/c4/18/1ac41879d4db8500b82067878ef82528.jpg', // Perfect Days
  ];

  @override
  Widget build(BuildContext context) {
    // safeArea menjaga agar UI tidak terpotong oleh notch
    return Scaffold(
      body: SafeArea(
        // membuat seluruh konten bisa di-scroll
        child: SingleChildScrollView(
          // menumpuk semua bagian UI kita secara vertikal
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- BAGIAN NOW PLAYING ---
              Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
                child: Text(
                  "Now Playing",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _buildNowPlayingSwiper(),
              const SizedBox(height: 24), //memberi jarak antar bagian
              // --- BAGIAN TRENDING ---
              _buildSectionTitle("Trending"),
              const SizedBox(height: 12), // jarak dari judul ke list
              _buildTrendingList(trendingImages),
              const SizedBox(height: 24), // jarak antar bagian
              // --- BAGIAN POPULAR ---
              _buildSectionTitle("Popular"),
              const SizedBox(height: 12),
              _buildPortraitList(portraitImages),
              const SizedBox(height: 24),

              // --- BAGIAN TOP RATED ---
              _buildSectionTitle("Top Rated"),
              const SizedBox(height: 12),
              _buildPortraitList(
                portraitImages.reversed.toList(),
              ), // balik listnya agar beda
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  /// widget untuk judul
  Widget _buildSectionTitle(String title) {
    return Padding(
      //memberi jarak di sekitar judul
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
      // row=horizontal
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "More",
            style: TextStyle(
              color: Colors.white.withOpacity(0.7), // Sedikit transparan
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// widget untuk Carousel Slider "Now Playing"
  Widget _buildNowPlayingSwiper() {
    return CarouselSlider.builder(
      itemCount: nowPlayingItems.length,
      // 'itemBuilder' adalah fungsi yang membangun SETIAP kartu
      itemBuilder: (BuildContext context, int index, int realIndex) {
        return _buildSwiperCard(nowPlayingItems[index]);
      },

      // 'options' adalah untuk mengatur tampilan carousel
      options: CarouselOptions(
        height: 350.0,
        viewportFraction: 0.85, // kartu di samping terlihat sedikit
        enlargeCenterPage: true, // kartu di tengah lebih besar
        autoPlay: true,
      ),
    );
  }

  /// widget untuk satu kartu di dalam Carousel
  Widget _buildSwiperCard(Map<String, String> item) {
    // ClipRRect untuk membuat sudut melengkung
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.0),
      // stack untuk menumpuk widget
      child: Stack(
        fit: StackFit.expand, // membuat tumpukan memenuhi kartu
        children: [
          // [LAPISAN 1: BELAKANG]
          Image.network(
            item['imageUrl']!,
            fit: BoxFit.cover,
            loadingBuilder:
                (
                  BuildContext context,
                  Widget child,
                  ImageChunkEvent? loadingProgress,
                ) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
            // Menambahkan errorBuilder untuk jaga-jaga jika gambar gagal dimuat
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[800],
                child: const Icon(Icons.error_outline, color: Colors.white),
              );
            },
          ),

          // [LAPISAN 2: TENGAH]
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.5, 1.0], // Gradient mulai dari tengah
              ),
            ),
          ),

          // [LAPISAN 3: DEPAN]
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Kolom Teks
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        item['title']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['subtitle']!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                // Tombol Panah
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Widget untuk list horizontal "Trending" (poster lebar)
  Widget _buildTrendingList(List<String> images) {
    // Tentukan ukuran kartu
    const double cardHeight = 100.0;
    const double cardWidth = 160.0;

    // SizedBox memberi 'wadah' dengan tinggi tetap untuk ListView
    return SizedBox(
      height: cardHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // PENTING!
        itemCount: images.length, // Berapa banyak item
        padding: const EdgeInsets.only(left: 16.0, right: 6.0), // Jarak di tepi
        itemBuilder: (context, index) {
          // Ini adalah satu poster
          return Padding(
            padding: const EdgeInsets.only(right: 10.0), // Jarak antar poster
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                images[index], // Ambil URL dari list
                width: cardWidth,
                height: cardHeight,
                fit: BoxFit.cover, // Penuhi kotak
                loadingBuilder:
                    (
                      BuildContext context,
                      Widget child,
                      ImageChunkEvent? loadingProgress,
                    ) {
                      if (loadingProgress == null) return child;
                      return Container(
                        // Beri background agar loadingnya rapi
                        width: cardWidth,
                        height: cardHeight,
                        color: Colors.grey[900],
                        child: Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2.0,
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: cardWidth,
                    height: cardHeight,
                    color: Colors.grey[800],
                    child: const Icon(Icons.error_outline, color: Colors.white),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  /// Widget untuk list horizontal "Popular" (poster tinggi)
  Widget _buildPortraitList(List<String> images) {
    // Tentukan ukuran kartu
    const double cardHeight = 180.0;
    const double cardWidth = 120.0;

    // SizedBox memberi 'wadah' dengan tinggi tetap untuk ListView
    return SizedBox(
      height: cardHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // PENTING!
        itemCount: images.length, // Berapa banyak item
        padding: const EdgeInsets.only(left: 16.0, right: 6.0), // Jarak di tepi
        itemBuilder: (context, index) {
          // Ini adalah satu poster
          return Padding(
            padding: const EdgeInsets.only(right: 10.0), // Jarak antar poster
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                images[index], // Ambil URL dari list
                width: cardWidth,
                height: cardHeight,
                fit: BoxFit.cover, // Penuhi kotak
                loadingBuilder:
                    (
                      BuildContext context,
                      Widget child,
                      ImageChunkEvent? loadingProgress,
                    ) {
                      if (loadingProgress == null) return child;
                      return Container(
                        // Beri background agar loadingnya rapi
                        width: cardWidth,
                        height: cardHeight,
                        color: Colors.grey[900],
                        child: Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2.0,
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: cardWidth,
                    height: cardHeight,
                    color: Colors.grey[800],
                    child: const Icon(Icons.error_outline, color: Colors.white),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
