import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan1_11pplg1/pages/film_page.dart';
import 'package:latihan1_11pplg1/pages/profile_page.dart';
import 'package:latihan1_11pplg1/pages/test_schedule_page.dart';

class NavbarController extends GetxController {
  var currentIndex = 0.obs;

  final List<String> titles = [
    "Film",
    "Studio",
    "Profil",
  ];

  final List<Widget> pages = [
    TestFilmPage(),
    TestSchedulePage(filmId: '', filmTitle: ''),
    ProfilePage(),
  ];

  void changePage(int index) {
    currentIndex.value = index;
  }
}
