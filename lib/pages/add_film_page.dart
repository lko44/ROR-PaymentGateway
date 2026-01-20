import 'package:flutter/material.dart';
import '../controllers/film_controller.dart';

class AddFilmPage extends StatelessWidget {
  final FilmController controller;

  const AddFilmPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Film')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller.titleC,
              decoration: const InputDecoration(labelText: 'Nama Film'),
            ),
            TextField(
              controller: controller.durationC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Durasi'),
            ),
            TextField(
              controller: controller.posterC,
              decoration: const InputDecoration(labelText: 'Poster URL'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => controller.addFilm(context),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
