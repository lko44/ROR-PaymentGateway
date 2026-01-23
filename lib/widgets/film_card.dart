import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/film_model.dart';
import '../controllers/film_controller.dart';
import '../pages/bayar_page.dart'; // ✅ WAJIB

class FilmCard extends StatelessWidget {
  final Film film;
  final FilmController controller;

  const FilmCard({
    super.key,
    required this.film,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Image.network(
          film.posterUrl,
          width: 55,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              const Icon(Icons.movie, size: 40),
        ),
        title: Text(
          film.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${film.duration} menit'),

        // ✅ FIX DI SINI
        trailing: Row(
          mainAxisSize: MainAxisSize.min, // WAJIB
          children: [
            IconButton(
              icon: const Icon(Icons.payment, color: Colors.green),
              onPressed: () {
                Get.to(() => BayarPage(), arguments: film);
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => controller.deleteFilm(film.id),
            ),
          ],
        ),
        onTap: () {
          controller.fillForEdit(film);

          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Edit Film'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: controller.titleC,
                    decoration:
                        const InputDecoration(labelText: 'Nama Film'),
                  ),
                  TextField(
                    controller: controller.durationC,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: 'Durasi'),
                  ),
                  TextField(
                    controller: controller.posterC,
                    decoration:
                        const InputDecoration(labelText: 'Poster URL'),
                  ),
                  TextField(
                    controller: controller.descriptionC,
                    decoration:
                        const InputDecoration(labelText: 'Deskripsi'),
                  ),
                  TextField(
                    controller: controller.authorC,
                    decoration:
                        const InputDecoration(labelText: 'Penulis'),
                  ),
                  TextField(
                    controller: controller.priceC,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: 'Harga'),
                  ),
                 
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () =>
                      controller.updateFilm(context, film.id),
                  child: const Text('Update'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
