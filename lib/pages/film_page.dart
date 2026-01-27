import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan1_11pplg1/routes/routes.dart';
import '../controllers/film_controller.dart';
import '../models/film_model.dart';
import '../widgets/film_grid_item.dart';
import 'profile_page.dart';

class TestFilmPage extends StatelessWidget {
  TestFilmPage({super.key});

  final FilmController controller = Get.put(FilmController());
  final RxInt _selectedIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double itemWidth = (screenWidth - 32) / 3;
    final double aspectRatio = 0.65;

    final List<Widget> pages = [
      Obx(() {
        final films = controller.films; // asumsikan RxList<Film>
        if (films.isEmpty) {
          return const Center(
            child: Text(
              "Belum ada film",
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: films.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: aspectRatio,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, i) {
            final film = films[i];
            return GestureDetector(
              onLongPress: () => controller.deleteFilm(film),
              child: FilmGridItem(film: film),
            );
          },
        );
      }),
      const ProfilePage(),
    ];

    return Obx(() => Scaffold(
          appBar: AppBar(
            title: Text(
              _selectedIndex.value == 0 ? 'Daftar Film' : 'Profil User',
            ),
            actions: [
              if (_selectedIndex.value == 0)
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => Get.toNamed(AppRoutes.addFilm),
                ),
            ],
          ),
          body: pages[_selectedIndex.value],
        ));
  }
}
