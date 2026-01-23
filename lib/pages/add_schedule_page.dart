import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan1_11pplg1/controllers/schedule_controller.dart';
import 'package:latihan1_11pplg1/models/film_model.dart';

class AddSchedulePage extends StatelessWidget {
  AddSchedulePage({super.key, required String filmId, required String filmTitle});

  final controller = Get.put(ScheduleController());
  
  String get filmId => controller.selectedFilmId.value;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Jadwal")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔥 DROPDOWN FILM
            StreamBuilder<List<Film>>(
              stream: controller.films,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                return Obx(() => DropdownButtonFormField<String>(
                  value: controller.selectedFilmId.value.isEmpty
                      ? null
                      : controller.selectedFilmId.value,
                  items: snapshot.data!
                      .map((film) => DropdownMenuItem(
                            value: film.id,
                            child: Text(film.title),
                          ))
                      .toList(),
                  onChanged: (v) {
                    final film = snapshot.data!
                        .firstWhere((f) => f.id == v);
                    controller.selectedFilmId.value = film.id;
                    controller.selectedFilmTitle.value = film.title;
                  },
                  decoration:
                      const InputDecoration(labelText: "Pilih Film"),
                ));
              },
            ),

            const SizedBox(height: 16),

            /// TANGGAL & JAM
            ElevatedButton(
              child: const Text("Pilih Tanggal & Jam"),
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                  initialDate: DateTime.now(),
                );
                if (date == null) return;

                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (time == null) return;

                controller.pickTime(DateTime(
                  date.year,
                  date.month,
                  date.day,
                  time.hour,
                  time.minute,
                ));
              },
            ),

            const SizedBox(height: 16),

            /// STUDIO
            DropdownButtonFormField<String>(
              items: ["Studio 1", "Studio 2"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              onChanged: (v) => controller.studioC.text = v!,
              decoration:
                  const InputDecoration(labelText: "Studio"),
            ),

            const SizedBox(height: 24),

            /// SIMPAN
            ElevatedButton(
              onPressed: () {
                if (controller.selectedFilmId.value.isEmpty) {
                  Get.snackbar("Error", "Pilih film dulu");
                  return;
                }
                controller.add(filmId, context
                );
              },
              child: const Text("Simpan Jadwal"),
            ),
          ],
        ),
      ),
    );
  }
}
