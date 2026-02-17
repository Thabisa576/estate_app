import 'package:flutter/material.dart';

enum ApartmentType { bachelor, superior, twoBedroom }

enum FloorLevel { ground, first }

class Apartment {
  final String id;
  final ApartmentType type;
  final FloorLevel floor;
  final String unitNumber;
  final double baseRent;
  final double squareMeters;
  final List<String> features;
  final List<String> imageUrls;
  final bool isAvailable;

  Apartment({
    required this.id,
    required this.type,
    required this.floor,
    required this.unitNumber,
    required this.baseRent,
    required this.squareMeters,
    required this.features,
    required this.imageUrls,
    required this.isAvailable,
  });

  String get typeName {
    switch (type) {
      case ApartmentType.bachelor:
        return 'Bachelor Unit';
      case ApartmentType.superior:
        return 'Superior Unit';
      case ApartmentType.twoBedroom:
        return '2-Bedroom Unit';
    }
  }

  String get floorName {
    switch (floor) {
      case FloorLevel.ground:
        return 'Ground Floor';
      case FloorLevel.first:
        return 'First Floor';
    }
  }
}

class ApartmentExtra {
  final String id;
  final String name;
  final double monthlyFee;
  final IconData icon;
  final String description;

  ApartmentExtra({
    required this.id,
    required this.name,
    required this.monthlyFee,
    required this.icon,
    required this.description,
  });
}

class ApplicationSummary {
  final Apartment selectedApartment;
  final List<ApartmentExtra> selectedExtras;
  final double adminFee;
  final double totalMonthlyCost;

  ApplicationSummary({
    required this.selectedApartment,
    required this.selectedExtras,
    required this.adminFee,
    required this.totalMonthlyCost,
  });
}
