import 'package:flutter/material.dart';
import 'package:latihan1_11pplg1/controllers/schedule_controller.dart';
import 'package:latihan1_11pplg1/models/schedule_model.dart';

class EditSchedulePage extends StatelessWidget {
  final Schedule schedule;
  final controller = ScheduleController();

  EditSchedulePage({super.key, required this.schedule});

  @override
  Widget build(BuildContext context) {
    // init data lama
    controller.studioC.text = schedule.studio;
    controller.selectedTime = schedule.time;

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Jadwal")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // INFO FILM (BIAR GA GOIB)
            Text(
              "Film ID: ${schedule.filmId}",
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: controller.studioC.text,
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

            const SizedBox(height: 16),

            ElevatedButton(
              child: const Text("Ubah Tanggal & Jam"),
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                  initialDate: controller.selectedTime!,
                );
                if (date == null) return;

                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.fromDateTime(
                    controller.selectedTime!,
                  ),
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

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () =>
                  controller.updateSchedule(schedule, context),
              child: const Text("Update Jadwal"),
            ),
          ],
        ),
      ),
    );
  }
}
