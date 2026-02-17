import 'package:flutter/material.dart';
import '../models/apartment.dart';
import '../services/apartment_service.dart';
import '../widgets/animated_button.dart';

class ExtrasSelectionPage extends StatefulWidget {
  const ExtrasSelectionPage({super.key});

  @override
  State<ExtrasSelectionPage> createState() => _ExtrasSelectionPageState();
}

class _ExtrasSelectionPageState extends State<ExtrasSelectionPage> {
  final List<ApartmentExtra> _availableExtras =
      ApartmentService.getAvailableExtras();
  final Map<String, bool> _selectedExtras = {};
  late Apartment _selectedApartment;
  double _adminFee = ApartmentService.getAdminFee();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args != null && args is Apartment) {
      _selectedApartment = args;
    }

    // Initialize all extras as not selected
    for (var extra in _availableExtras) {
      _selectedExtras[extra.id] = false;
    }
  }

  double get _extrasTotal {
    double total = 0;
    for (var extra in _availableExtras) {
      if (_selectedExtras[extra.id] == true) {
        total += extra.monthlyFee;
      }
    }
    return total;
  }

  double get _totalMonthlyCost {
    return _selectedApartment.baseRent + _extrasTotal + _adminFee;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Customize Your Apartment'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  _buildStepIndicator(1, 'Type', true),
                  _buildStepLine(),
                  _buildStepIndicator(2, 'Floor', true),
                  _buildStepLine(),
                  _buildStepIndicator(3, 'Unit', true),
                  _buildStepLine(),
                  _buildStepIndicator(4, 'Extras', true),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Selected unit summary
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.blue.shade100),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_circle,
                              color: Colors.green.shade600,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Unit ${_selectedApartment.unitNumber}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${_selectedApartment.typeName} • ${_selectedApartment.floorName}',
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'R${_selectedApartment.baseRent.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    const Text(
                      'Optional Extras',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Customize your apartment with these add-ons',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 16),

                    // Extras list
                    ..._availableExtras.map((extra) => _buildExtraCard(extra)),

                    const SizedBox(height: 24),

                    // Cost summary
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          _buildCostRow(
                            'Base Rent',
                            _selectedApartment.baseRent,
                          ),
                          if (_extrasTotal > 0) ...[
                            const Divider(height: 24),
                            _buildCostRow('Extras Total', _extrasTotal),
                          ],
                          _buildCostRow('Admin Fee', _adminFee),
                          const Divider(height: 24, thickness: 2),
                          _buildCostRow(
                            'Total Monthly',
                            _totalMonthlyCost,
                            isTotal: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            // Bottom continue button
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: AnimatedButton(
                onPressed: () {
                  List<ApartmentExtra> selected = [];
                  for (var extra in _availableExtras) {
                    if (_selectedExtras[extra.id] == true) {
                      selected.add(extra);
                    }
                  }

                  Navigator.pushNamed(
                    context,
                    '/application-summary',
                    arguments: {
                      'apartment': _selectedApartment,
                      'extras': selected,
                      'adminFee': _adminFee,
                      'total': _totalMonthlyCost,
                    },
                  );
                },
                text: 'Continue to Summary',
                icon: Icons.arrow_forward,
                isDisabled: false,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExtraCard(ApartmentExtra extra) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: CheckboxListTile(
        value: _selectedExtras[extra.id] ?? false,
        onChanged: (value) {
          setState(() {
            _selectedExtras[extra.id] = value ?? false;
          });
        },
        title: Text(
          extra.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(extra.description),
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(extra.icon, color: Colors.blue, size: 24),
        ),
        activeColor: Colors.green,
        checkColor: Colors.white,
      ),
    );
  }

  Widget _buildCostRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black87 : Colors.grey.shade700,
            ),
          ),
          Text(
            'R${amount.toStringAsFixed(0)}',
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: FontWeight.bold,
              color: isTotal ? Colors.green.shade700 : Colors.black87,
            ),
          ),
        ],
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
              child: isActive && step < 4
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : Text(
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
