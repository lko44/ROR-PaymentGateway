import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:latihan1_11pplg1/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:latihan1_11pplg1/firebase_options.dart';
import 'package:latihan1_11pplg1/routes/pages.dart';
import 'package:latihan1_11pplg1/routes/routes.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Firebase init dengan FirebaseOptions
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await dotenv.load(fileName: ".env");

  // ✅ NotificationController dipasang sebelum runApp
  // Get.put(NotificationController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Menu Film',
      initialRoute: AppRoutes.film,
      getPages: AppPages.pages,
      theme: ThemeData(primarySwatch: Colors.brown),
    );
  }
}
