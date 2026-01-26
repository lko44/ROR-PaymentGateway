import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/film_controller.dart';

class EditFilmPage extends StatelessWidget {
  final String filmId;
  EditFilmPage({super.key, required this.filmId});

  final FilmController controller = Get.find<FilmController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Film')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildEditField(controller.titleC, 'Nama Film'),
            _buildEditField(controller.durationC, 'Durasi', isNumber: true),
            _buildEditField(controller.posterC, 'Poster URL'),
            _buildEditField(controller.descriptionC, 'Deskripsi', maxLines: 3),
            _buildEditField(controller.authorC, 'Penulis'),
            _buildEditField(controller.priceC, 'Harga', isNumber: true),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                ),
                onPressed: () => controller.updateFilm(context, filmId),
                child: const Text(
                  'UPDATE DATA',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditField(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFF252525),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
