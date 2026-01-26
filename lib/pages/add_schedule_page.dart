import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/schedule_controller.dart';
import '../models/film_model.dart';

class AddSchedulePage extends StatelessWidget {
  AddSchedulePage({
    super.key,
    required String filmId,
    required String filmTitle,
  });

  final controller = Get.find<ScheduleController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Jadwal Tayang")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Pilih Film", style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),
            StreamBuilder<List<Film>>(
              stream: controller.films,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const LinearProgressIndicator();
                return Obx(
                  () => DropdownButtonFormField<String>(
                    dropdownColor: const Color(0xFF1E1E1E),
                    value: controller.selectedFilmId.value.isEmpty
                        ? null
                        : controller.selectedFilmId.value,
                    items: snapshot.data!
                        .map(
                          (f) => DropdownMenuItem(
                            value: f.id,
                            child: Text(f.title),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => controller.selectedFilmId.value = v!,
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Color(0xFF1E1E1E),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            ListTile(
              tileColor: const Color(0xFF1E1E1E),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              leading: const Icon(
                Icons.calendar_today,
                color: Colors.blueAccent,
              ),
              title: const Text("Pilih Waktu Tayang"),
              onTap: () async {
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
                controller.pickTime(
                  DateTime(
                    date.year,
                    date.month,
                    date.day,
                    time.hour,
                    time.minute,
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              dropdownColor: const Color(0xFF1E1E1E),
              items: [
                "Studio 1",
                "Studio 2",
                "Studio 3",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => controller.studioC.text = v!,
              decoration: const InputDecoration(
                labelText: "Pilih Studio",
                filled: true,
                fillColor: Color(0xFF1E1E1E),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>
                    controller.add(controller.selectedFilmId.value, context),
                child: const Text("SIMPAN JADWAL"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
