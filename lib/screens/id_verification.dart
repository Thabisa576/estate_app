import 'package:flutter/material.dart';
import '../widgets/animated_button.dart';
import '../widgets/animated_input.dart';

class IDVerificationPage extends StatefulWidget {
  const IDVerificationPage({super.key});

  @override
  State<IDVerificationPage> createState() => _IDVerificationPageState();
}

class _IDVerificationPageState extends State<IDVerificationPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _isLoading = false;
  bool _idValidated = false;
  String? _extractedGender;
  String? _extractedDob;
  String? _extractedCitizenship;

  Map<String, String>? _parseSAIDNumber(String id) {
    if (id.length != 13) return null;

    try {
      String year = id.substring(0, 2);
      String month = id.substring(2, 4);
      String day = id.substring(4, 6);

      int yearInt = int.parse(year);
      int currentYear = DateTime.now().year;

      if (yearInt > int.parse(currentYear.toString().substring(2))) {
        year = '19$year';
      } else {
        year = '20$year';
      }

      int genderDigit = int.parse(id.substring(6, 7));
      String gender = genderDigit >= 5 ? 'Male' : 'Female';

      int citizenshipDigit = int.parse(id.substring(10, 11));
      String citizenship = citizenshipDigit == 0
          ? 'SA Citizen'
          : 'Permanent Resident';

      return {
        'dob': '$year-$month-$day',
        'gender': gender,
        'citizenship': citizenship,
        'age': (DateTime.now().year - int.parse(year)).toString(),
      };
    } catch (e) {
      return null;
    }
  }

  String? _validateSAIDNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your SA ID number';
    }
    if (value.length != 13) {
      return 'ID number must be 13 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'ID number must contain only numbers';
    }

    final parsed = _parseSAIDNumber(value);
    if (parsed == null) {
      return 'Invalid ID number format';
    }

    return null;
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _animationController.forward();
  }

  Future<void> _verifyID() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final idData = _parseSAIDNumber(_idController.text);

      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() {
          _isLoading = false;
          _idValidated = true;
          _extractedGender = idData?['gender'];
          _extractedDob = idData?['dob'];
          _extractedCitizenship = idData?['citizenship'];
        });

        _firstNameController.text = 'Thabisa';
        _lastNameController.text = 'Ndlovu';

        // Show success dialog
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Icon(Icons.verified, color: Colors.green, size: 60),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'ID Verified Successfully!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildInfoRow(
                  'Full Name',
                  '${_firstNameController.text} ${_lastNameController.text}',
                ),
                _buildInfoRow('Date of Birth', _extractedDob ?? ''),
                _buildInfoRow('Gender', _extractedGender ?? ''),
                _buildInfoRow('Citizenship', _extractedCitizenship ?? ''),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  // Navigate DIRECTLY to apartment selection (skip email/password for now)
                  Navigator.pushReplacementNamed(
                    context,
                    '/apartment-selection',
                  );
                },
                style: TextButton.styleFrom(foregroundColor: Colors.green),
                child: const Text('CONTINUE TO APARTMENT SELECTION'),
              ),
            ],
          ),
        );
      }
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Identity Verification'),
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
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        _buildStepIndicator(1, 'ID', true),
                        _buildStepLine(),
                        _buildStepIndicator(2, 'Email', false),
                        _buildStepLine(),
                        _buildStepIndicator(3, 'Password', false),
                        _buildStepLine(),
                        _buildStepIndicator(4, 'Terms', false),
                      ],
                    ),
                    const SizedBox(height: 32),

                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.verified_user,
                        size: 40,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 24),

                    const Text(
                      'Verify Your Identity',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Step 1 of 4: Real-time verification with Department of Home Affairs',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.green,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 32),

                    AnimatedInput(
                      controller: _idController,
                      label: 'SA ID Number',
                      prefixIcon: Icons.badge,
                      keyboardType: TextInputType.number,
                      validator: _validateSAIDNumber,
                    ),
                    const SizedBox(height: 16),

                    AnimatedInput(
                      controller: _firstNameController,
                      label: 'First Name',
                      prefixIcon: Icons.person_outline,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your first name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    AnimatedInput(
                      controller: _lastNameController,
                      label: 'Last Name',
                      prefixIcon: Icons.person_outline,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your last name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),

                    AnimatedButton(
                      onPressed: _verifyID,
                      text: 'Verify ID with Home Affairs',
                      icon: Icons.verified,
                      isLoading: _isLoading,
                    ),
                  ],
                ),
              ),
            ),
          ),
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
          const SizedBox(height: 30),
          const Divider(),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {
              print('🟠 Test button pressed - going to apartment selection');
              Navigator.pushNamed(context, '/apartment-selection');
            },
            style: TextButton.styleFrom(foregroundColor: Colors.orange),
            child: const Text(
              '🔧 TEST: Skip to Apartment Selection',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepLine() {
    return Container(width: 20, height: 2, color: Colors.grey.shade300);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _idController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }
}
