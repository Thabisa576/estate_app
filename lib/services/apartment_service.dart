import 'package:flutter/material.dart';
import '../models/apartment.dart';

class ApartmentService {
  static List<Apartment> getAvailableApartments() {
    return [
      Apartment(
        id: 'B101',
        type: ApartmentType.bachelor,
        floor: FloorLevel.ground,
        unitNumber: 'B101',
        baseRent: 4500.0,
        squareMeters: 35.0,
        features: ['Open plan', 'Kitchenette', 'Bathroom', 'Built-in closet'],
        imageUrls: [
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267',
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688',
        ],
        isAvailable: true,
      ),
      Apartment(
        id: 'B102',
        type: ApartmentType.bachelor,
        floor: FloorLevel.ground,
        unitNumber: 'B102',
        baseRent: 4500.0,
        squareMeters: 35.0,
        features: ['Open plan', 'Kitchenette', 'Bathroom', 'Garden view'],
        imageUrls: [
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267',
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688',
        ],
        isAvailable: true,
      ),
      Apartment(
        id: 'S201',
        type: ApartmentType.superior,
        floor: FloorLevel.first,
        unitNumber: 'S201',
        baseRent: 6500.0,
        squareMeters: 50.0,
        features: ['Separate bedroom', 'Full kitchen', 'Bathroom', 'Balcony'],
        imageUrls: [
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267',
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688',
        ],
        isAvailable: true,
      ),
      Apartment(
        id: 'T301',
        type: ApartmentType.twoBedroom,
        floor: FloorLevel.first,
        unitNumber: 'T301',
        baseRent: 8500.0,
        squareMeters: 75.0,
        features: [
          '2 Bedrooms',
          'Full kitchen',
          '2 Bathrooms',
          'Large balcony',
        ],
        imageUrls: [
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267',
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688',
        ],
        isAvailable: true,
      ),
    ];
  }

  static List<ApartmentExtra> getAvailableExtras() {
    return [
      ApartmentExtra(
        id: 'furniture',
        name: 'Furniture Package',
        monthlyFee: 500.0,
        icon: Icons.chair,
        description: 'Bed, couch, dining table, and wardrobe',
      ),
      ApartmentExtra(
        id: 'appliances',
        name: 'Appliance Package',
        monthlyFee: 400.0,
        icon: Icons.kitchen,
        description: 'Fridge, stove, microwave, and washing machine',
      ),
      ApartmentExtra(
        id: 'parking',
        name: 'Parking Bay',
        monthlyFee: 300.0,
        icon: Icons.local_parking,
        description: 'Secure covered parking bay',
      ),
      ApartmentExtra(
        id: 'internet',
        name: 'Fiber Internet',
        monthlyFee: 350.0,
        icon: Icons.wifi,
        description: 'High-speed fiber internet included',
      ),
    ];
  }

  static double getAdminFee() => 1000.0;
}
