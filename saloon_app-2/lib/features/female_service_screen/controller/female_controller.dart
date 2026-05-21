import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FemaleController extends GetxController {
  final List<Map<String, dynamic>> services = [
    {
      'title': 'Haircuts',
      'icon': Icons.content_cut,
      'color': const Color(0xFFEEEBFF),
      'iconColor': const Color(0xFF7B5CE5),
    },
     {
      'title': 'facial',
      'icon': Icons.local_florist,
      'color': const Color(0xFFEEEBFF),
      'iconColor': const Color(0xFF7B5CE5),
    },
    {
      'title': 'waxin',
      'icon': Icons.brush,
      'color': const Color(0xFFEEEBFF),
      'iconColor': const Color(0xFF7B5CE5),
    },
    {
      'title': 'massage',
      'icon': Icons.spa,
      'color': const Color(0xFFEEEBFF),
      'iconColor': const Color(0xFF7B5CE5),
    },
    {
      'title': 'Nails',
      'icon': Icons.back_hand,
      'color': const Color(0xFFEEEBFF),
      'iconColor': const Color(0xFF7B5CE5),
    },
  ];

  final List<Map<String, dynamic>> topRatedSalons = [
    {
      'title': 'Luxe Hair Gloss & Style',
      'location': '1.2 miles away',
      'rating': '4.9',
      'reviews': '(120 reviews)',
      'imageUrl': 'assets/images/bridal_female_img.jpg',
    },
    {
      'title': 'Oxygen Infusion Facial',
      'location': '3.8 miles away',
      'rating': '4.8',
      'reviews': '(94 reviews)',
      'imageUrl': 'assets/images/hydrafacial_female_img.jpg',
    },
    {
      'title': 'Signature Mani-Pedi',
      'location': '2.6 miles away',
      'rating': '5.0',
      'reviews': '(45 reviews)',
      'imageUrl': 'assets/images/premium_nail_female_img.jpeg',
    },
    {
      'title': 'Foot Reflexology',
      'location': '2.6 miles away',
      'rating': '5.0',
      'reviews': '(45 reviews)',
      'imageUrl': 'assets/images/foot-reflexology_massage_female_img.jpeg',
    },
  ];
}
