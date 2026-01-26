import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/film_controller.dart';

class AddFilmPage extends StatelessWidget {
  AddFilmPage({super.key});

  final FilmController controller = Get.find<FilmController>();

  @override
  Widget build(BuildContext context) {
    final double paddingValue = MediaQuery.of(context).size.width * 0.05;

    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Film Baru')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(paddingValue),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTextField(controller.titleC, 'Nama Film', Icons.movie),
            _buildTextField(
              controller.durationC,
              'Durasi (Menit)',
              Icons.timer,
              isNumber: true,
            ),
            _buildTextField(controller.posterC, 'Poster URL', Icons.image),
            _buildTextField(
              controller.descriptionC,
              'Deskripsi',
              Icons.description,
              maxLines: 3,
            ),
            _buildTextField(
              controller.authorC,
              'Penulis/Sutradara',
              Icons.person,
            ),
            _buildTextField(
              controller.priceC,
              'Harga Tiket',
              Icons.confirmation_number,
              isNumber: true,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => controller.addFilm(context),
              child: const Text(
                'SIMPAN FILM',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool isNumber = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        maxLines: maxLines,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
          filled: true,
          fillColor: const Color(0xFF1E1E1E),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          labelStyle: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
