import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/film_model.dart';
import 'package:latihan1_11pplg1/controllers/payment_controller.dart';

class BayarPage extends StatelessWidget {
  const BayarPage({super.key, });

  @override
  Widget build(BuildContext context) {
    
    final Film film = Get.arguments as Film;

    return Scaffold(
      body: Stack(
        children: [
          /// Background poster
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.network(
              film.posterUrl,
              fit: BoxFit.cover,
            ),
          ),

          /// Blur effect
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              color: Colors.black.withOpacity(0.4),
            ),
          ),

          /// Content
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// AppBar custom
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Get.back(),
                ),
                const Spacer(),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        film.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        film.description ?? '',
                        
                        
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white70),
                      ),

                      const SizedBox(height: 16),

                      _infoRow("Durasi", "${film.duration} menit"),
                      _infoRow("Penulis", film.author ?? "-"),
                      _infoRow("Harga", "Rp ${film.price}"),
                      
                      
                      

                      const SizedBox(height: 20),

                      /// Button Bayar
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.payment),
                          label: const Text(
                            "Bayar Sekarang",
                            style: TextStyle(fontSize: 16),
                          ),
                          onPressed: () {
                            Get.snackbar(
                              "Pembayaran",
                              "Pembayaran ${film.title} berhasil",
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          Text(value, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
