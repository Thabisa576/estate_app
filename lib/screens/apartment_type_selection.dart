import 'package:flutter/material.dart';
import '../models/apartment.dart';
import '../widgets/animated_button.dart';

class ApartmentTypeSelectionPage extends StatefulWidget {
  const ApartmentTypeSelectionPage({super.key});

  @override
  State<ApartmentTypeSelectionPage> createState() =>
      _ApartmentTypeSelectionPageState();
}

class _ApartmentTypeSelectionPageState
    extends State<ApartmentTypeSelectionPage> {
  ApartmentType? _selectedType;
  FloorLevel? _selectedFloor;

  final List<Map<String, dynamic>> apartmentTypes = [
    {
      'type': ApartmentType.bachelor,
      'name': 'Bachelor Unit',
      'price': 'R4,500',
      'size': '35m²',
      'icon': Icons.weekend,
      'features': ['Open plan living', 'Kitchenette', 'Private bathroom'],
    },
    {
      'type': ApartmentType.superior,
      'name': 'Superior Unit',
      'price': 'R6,500',
      'size': '50m²',
      'icon': Icons.apartment,
      'features': ['Separate bedroom', 'Full kitchen', 'Private balcony'],
    },
    {
      'type': ApartmentType.twoBedroom,
      'name': '2-Bedroom Unit',
      'price': 'R8,500',
      'size': '75m²',
      'icon': Icons.family_restroom,
      'features': [
        '2 Bedrooms',
        'Full kitchen',
        '2 Bathrooms',
        'Large balcony',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Apartment Selection'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress indicator
              Row(
                children: [
                  _buildStepIndicator(1, 'Type', true),
                  _buildStepLine(),
                  _buildStepIndicator(2, 'Floor', false),
                  _buildStepLine(),
                  _buildStepIndicator(3, 'Unit', false),
                  _buildStepLine(),
                  _buildStepIndicator(4, 'Extras', false),
                ],
              ),
              const SizedBox(height: 32),

              // Header
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.apartment,
                  size: 40,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Choose Apartment Type',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Step 1 of 4: Select your preferred apartment type',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.green,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 32),

              // Apartment type cards
              ...apartmentTypes.map((type) => _buildApartmentTypeCard(type)),

              const SizedBox(height: 32),

              // Floor selection
              const Text(
                'Select Floor Level',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _buildFloorCard(FloorLevel.ground, 'Ground Floor'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildFloorCard(FloorLevel.first, 'First Floor'),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Continue button
              // Continue button
              AnimatedButton(
                onPressed: (_selectedType != null && _selectedFloor != null)
                    ? () {
                        Navigator.pushNamed(
                          context,
                          '/available-units',
                          arguments: {
                            'type': _selectedType,
                            'floor': _selectedFloor,
                          },
                        );
                      }
                    : () {},
                text: 'View Available Units',
                icon: Icons.arrow_forward,
                isDisabled: _selectedType == null || _selectedFloor == null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildApartmentTypeCard(Map<String, dynamic> type) {
    bool isSelected = _selectedType == type['type'];
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedType = type['type'] as ApartmentType;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? Colors.blue : Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                type['icon'] as IconData,
                color: isSelected ? Colors.white : Colors.grey.shade600,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    type['name'] as String,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.blue : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '${type['price']}/mo',
                        style: TextStyle(
                          color: Colors.green.shade600,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('•', style: TextStyle(color: Colors.grey.shade400)),
                      const SizedBox(width: 8),
                      Text(
                        type['size'] as String,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isSelected) const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _buildFloorCard(FloorLevel floor, String label) {
    bool isSelected = _selectedFloor == floor;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFloor = floor;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              floor == FloorLevel.ground ? Icons.grass : Icons.stairs,
              color: isSelected ? Colors.blue : Colors.grey.shade600,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.blue : Colors.grey.shade600,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator(int step, String label, bool isActive) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? Colors.green : Colors.grey.shade200,
            ),
            child: Center(
              child: Text(
                step.toString(),
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isActive ? Colors.green : Colors.grey.shade500,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepLine() {
    return Container(width: 20, height: 2, color: Colors.grey.shade300);
  }
}
