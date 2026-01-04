import 'package:flutter/material.dart';
import 'package:eco_poin_app/config/app_colors.dart';
import 'package:eco_poin_app/screens/mitra/mitra_dashboard_screen.dart';

class IntroductionScreen extends StatefulWidget {
  const IntroductionScreen({super.key});

  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _introData = [
    {
      "title": "Kelola Sampah Jadi Poin",
      "desc": "Ubah sampah rumah tangga Anda menjadi saldo yang bermanfaat.",
      "image": "assets/images/intro1.png" // Ganti dengan asset Anda
    },
    {
      "title": "Dukung Lingkungan",
      "desc": "Ikut berkontribusi dalam menjaga kebersihan lingkungan sekitar.",
      "image": "assets/images/intro2.png"
    },
    {
      "title": "Mudah & Transparan",
      "desc": "Pantau setoran dan saldo Anda secara real-time kapan saja.",
      "image": "assets/images/intro3.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: _introData.length,
            itemBuilder: (context, index) => _buildPageContent(index),
          ),
          
          // Indikator Titik & Tombol
          Positioned(
            bottom: 60,
            left: 20,
            right: 20,
            child: Column(
              children: [
                // Dots Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _introData.length,
                    (index) => _buildIndicator(index == _currentPage),
                  ),
                ),
                const SizedBox(height: 40),
                
                // Tombol Lanjut / Mulai
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      if (_currentPage == _introData.length - 1) {
                        // Jika di slide terakhir, masuk ke Dashboard
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const MitraDashboardWrapper()),
                        );
                      } else {
                        // Geser ke slide berikutnya
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    child: Text(
                      _currentPage == _introData.length - 1 ? "MENGERTI" : "LANJUT",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageContent(int index) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Gambar/Icon Slide
          Container(
            height: 250,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F5E9),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(Icons.eco, size: 120, color: Color(0xFF2E7D32)),
            ),
          ),
          const SizedBox(height: 50),
          Text(
            _introData[index]["title"]!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)),
          ),
          const SizedBox(height: 20),
          Text(
            _introData[index]["desc"]!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF2E7D32) : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}