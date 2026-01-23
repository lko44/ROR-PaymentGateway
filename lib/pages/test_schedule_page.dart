import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/schedule_controller.dart';
import '../models/schedule_model.dart';
import 'add_schedule_page.dart';
import 'edit_schedule_page.dart';
import '../widgets/schedule_card.dart';

class TestSchedulePage extends StatelessWidget {
  final String filmId;
  final String filmTitle;

  // Properly managed GetX controller
  final ScheduleController controller = Get.put(ScheduleController());

  TestSchedulePage({super.key, required this.filmId, required this.filmTitle});

  @override
  Widget build(BuildContext context) {
    // Use the passed filmId, fallback to the real one for testing
    final usedFilmId = filmId.isNotEmpty ? filmId : 'UP52Z1xHeBOX1SjB0Cmu';

    if (usedFilmId.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('Jadwal - $filmTitle')),
        body: const Center(child: Text("Error: filmId not provided")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Jadwal - $filmTitle')),
      body: StreamBuilder<List<Schedule>>(
        stream: controller.byFilm(usedFilmId),
        builder: (context, snapshot) {
          // Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error state
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          // No schedules found
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                "Belum ada jadwal untuk film ini.\nTekan tombol + untuk menambahkan.",
                textAlign: TextAlign.center,
              ),
            );
          }

          final schedules = snapshot.data!;

          return ListView.builder(
            itemCount: schedules.length,
            itemBuilder: (context, i) {
              final s = schedules[i];
              return ScheduleCard(
                schedule: s,
                onEdit: () => Get.to(() => EditSchedulePage(schedule: s)),
                onDelete: () async {
                  await controller.delete(s.id);
                  Get.snackbar('Berhasil', 'Jadwal dihapus');
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Get.to(() => AddSchedulePage(filmId: usedFilmId, filmTitle: filmTitle));
        },
      ),
    );
  }
}
