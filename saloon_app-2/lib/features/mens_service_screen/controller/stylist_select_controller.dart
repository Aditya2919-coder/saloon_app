import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StylistSelectController extends GetxController {
  int? selectedStylistIndex;

  void selectStylist(int index) {
    selectedStylistIndex = index;
    update();
  }

  final List<Map<String, dynamic>> stylists = [
    {
      "type": "generic",
      "title": "Any Stylist",
      "subtitle": "Next available stylist",
      "icon": Icons.people_outline
    },
    {
      "type": "generic",
      "title": "Multiple Stylists",
      "subtitle": "Choose per service",
      "icon": Icons.person_add_alt
    },
    {
      "type": "person",
      "name": "John Doe",
      "role": "Hair Specialist",
      "isTopRated": true,
      "imageUrl": "assets/images/urban-beauty-studio-img.jpg"
    },
    {
      "type": "person",
      "name": "Anna Lee",
      "role": "Hair Dresser",
      "isTopRated": true,
      "imageUrl": "assets/images/classic-care-img.jpg"
    },
    {
      "type": "person",
      "name": "Ella Ford",
      "role": "Hair Specialist",
      "isTopRated": false,
      "imageUrl": "assets/images/classic-fade-cut.jpg"
    },
    {
      "type": "person",
      "name": "Marsh Donnell",
      "role": "Hair Specialist",
      "isTopRated": false,
      "imageUrl": "assets/images/style-studio-img.jpg"
    }


  ];
}
