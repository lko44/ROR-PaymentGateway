import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:latihan1_11pplg1/pages/add_Film_page.dart';
import 'package:latihan1_11pplg1/routes/routes.dart';
import '../controllers/film_controller.dart';
import '../models/film_model.dart';
import '../widgets/film_card.dart';

class TestFilmPage extends StatelessWidget {
  TestFilmPage({super.key});

  final FilmController controller = FilmController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test CRUD Film')),
      body: StreamBuilder<List<Film>>(
        stream: controller.films,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final films = snapshot.data!;

          return RefreshIndicator(
            onRefresh: () {
              return Future.delayed(const Duration(seconds: 1));
            },
            child: ListView.builder(
              itemCount: films.length,
              itemBuilder: (context, i) {
                return FilmCard(film: films[i], controller: controller);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.clearForm();
          Get.toNamed(AppRoutes.addFilm);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
