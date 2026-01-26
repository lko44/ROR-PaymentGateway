import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan1_11pplg1/routes/routes.dart';
import '../controllers/film_controller.dart';
import '../models/film_model.dart';
import '../widgets/film_grid_item.dart';
import 'profile_page.dart'; // Import halaman profile

class TestFilmPage extends StatefulWidget {
  const TestFilmPage({super.key});

  @override
  State<TestFilmPage> createState() => _TestFilmPageState();
}

class _TestFilmPageState extends State<TestFilmPage> {
  final FilmController controller = Get.put(FilmController());
  
  // State lokal untuk mengatur tab aktif (0 = Film, 1 = Profile)
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // 🔥 MEDIA QUERY untuk Responsif Grid
    // Kita ingin lebar 3 kolom.
    final screenWidth = MediaQuery.of(context).size.width;
    final double itemWidth = (screenWidth - 32) / 3; // 32 adalah total padding kiri kanan
    // Kita ingin memanjang 4 baris dalam satu layar (kira-kira).
    // Jadi tinggi item = (tinggi layar - appbar - nav) / 4. 
    // Tapi biar aman kita pakai rasio aspek standar poster (0.6 - 0.7).
    final double aspectRatio = 0.65; 

    // List Halaman untuk Navigasi Bawah
    final List<Widget> pages = [
      // HALAMAN 1: GRID FILM
      StreamBuilder<List<Film>>(
        stream: controller.films,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada film", style: TextStyle(color: Colors.white)));
          }

          final films = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: films.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // 🔥 MELEBAR 3 KOLOM
              childAspectRatio: aspectRatio, // Rasio tinggi/lebar
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, i) {
              return FilmGridItem(film: films[i]);
            },
          );
        },
      ),

      // HALAMAN 2: PROFILE
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Daftar Film' : 'Profil User'),
        actions: [
          // Tombol tambah film hanya muncul di tab Film
          if (_selectedIndex == 0)
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => Get.toNamed(AppRoutes.addFilm),
            ),
        ],
      ),
      
      // Menampilkan body sesuai tab yang dipilih
      body: pages[_selectedIndex],

      // 🔥 NAVIGASI BAWAH (Film & Profile)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: 'Film',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}