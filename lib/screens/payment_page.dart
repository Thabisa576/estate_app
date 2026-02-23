import 'package:flutter/material.dart';
import '../widgets/animated_button.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  // Mock data - in real app, this would come from API/database
  final Map<String, dynamic> _walletData = {
    'balance': 190.73,
    'vatIncl': 190.73,
    'vatExcl': 165.86,
    'lastUpdate': '15/02/2026 13:33',
    'utilities': [
      {
        'type': 'Water',
        'meterNumber': '41258427578',
        'creditBalance': -16.038,
        'unit': 'kL',
        'status': 'low',
        'color': Colors.orange,
        'icon': Icons.water_drop,
      },
      {
        'type': 'Electricity',
        'meterNumber': '250395860',
        'creditBalance': 120.50,
        'unit': 'kWh',
        'status': 'good',
        'color': Colors.blue,
        'icon': Icons.electric_bolt,
      },
      {
        'type': 'Gas',
        'meterNumber': '7890123456',
        'creditBalance': 45.75,
        'unit': 'kg',
        'status': 'good',
        'color': Colors.orange.shade800,
        'icon': Icons.local_fire_department,
      },
    ],
  };

  String? _selectedUtility;
  double _purchaseAmount = 0;
  final TextEditingController _amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Property Wallet',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Goes back to previous screen
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/home'); // Go to home
            },
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // Navigate to transaction history
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Transaction history coming soon'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Show notifications
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No new notifications'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Wallet Balance Card
            _buildWalletCard(),
            
            const SizedBox(height: 24),
            
            // Quick Actions
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildQuickActions(),
            
            const SizedBox(height: 24),
            
            // Utility Meters
            const Text(
              'Utility Meters',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildUtilityMeters(),
            
            const SizedBox(height: 24),
            
            // Purchase Section (if utility selected)
            if (_selectedUtility != null) _buildPurchaseSection(),
            
            const SizedBox(height: 24),
            
            // Recent Transactions
            const Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildRecentTransactions(),
            
            // Back to Home button
            const SizedBox(height: 20),
            AnimatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              text: 'Back to Home',
              icon: Icons.home,
              color: Colors.blue,
              isDisabled: false,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Quick top-up
          _showTopUpDialog();
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add_card, color: Colors.white),
      ),
    );
  }

  Widget _buildWalletCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue.shade700,
            Colors.blue.shade400,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.account_balance_wallet, color: Colors.white, size: 24),
              SizedBox(width: 8),
              Text(
                'Wallet Balance',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'R${_walletData['balance'].toStringAsFixed(2)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'VAT Incl: ',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                Text(
                  'R${_walletData['vatIncl'].toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Excl: ',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                Text(
                  'R${_walletData['vatExcl'].toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.update, color: Colors.white70, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    'Last Update: ${_walletData['lastUpdate']}',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
              GestureDetector(
                onTap: _showTopUpDialog,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.add, color: Colors.blue, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'Top Up',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            icon: Icons.water_drop,
            label: 'Buy Water',
            color: Colors.blue,
            onTap: () {
              setState(() {
                _selectedUtility = 'Water';
              });
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            icon: Icons.electric_bolt,
            label: 'Buy Electricity',
            color: Colors.amber.shade700,
            onTap: () {
              setState(() {
                _selectedUtility = 'Electricity';
              });
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            icon: Icons.local_fire_department,
            label: 'Pay Rent',
            color: Colors.green,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Rent payment coming soon'),
                  backgroundColor: Colors.green,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUtilityMeters() {
    return Column(
      children: _walletData['utilities'].map<Widget>((utility) {
        return _buildUtilityCard(utility);
      }).toList(),
    );
  }

  Widget _buildUtilityCard(Map<String, dynamic> utility) {
    bool isSelected = _selectedUtility == utility['type'];
    Color statusColor = utility['creditBalance'] < 0 ? Colors.red : utility['color'];
    String statusText = utility['creditBalance'] < 0 ? 'Low Credit' : 'Active';
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedUtility = utility['type'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? utility['color'].withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? utility['color'] : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: utility['color'].withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                utility['icon'],
                color: utility['color'],
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    utility['type'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Meter: ${utility['meterNumber']}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${utility['creditBalance'].toStringAsFixed(2)} ${utility['unit']}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: utility['creditBalance'] < 0 ? Colors.red : Colors.black87,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPurchaseSection() {
    Map<String, dynamic> selectedUtil = _walletData['utilities'].firstWhere(
      (u) => u['type'] == _selectedUtility,
    );
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: selectedUtil['color'].withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selectedUtil['color'].withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(selectedUtil['icon'], color: selectedUtil['color']),
                  const SizedBox(width: 8),
                  Text(
                    'Purchase ${selectedUtil['type']}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: selectedUtil['color'],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter amount (R)',
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: selectedUtil['color'], width: 2),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _purchaseAmount = double.tryParse(value) ?? 0;
                  });
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildQuickAmount(selectedUtil['color'], 50),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildQuickAmount(selectedUtil['color'], 100),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildQuickAmount(selectedUtil['color'], 200),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildQuickAmount(selectedUtil['color'], 500),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              AnimatedButton(
                onPressed: _purchaseAmount > 0 ? () {
                  _processPayment(selectedUtil);
                } : () {},
                text: 'Pay R${_purchaseAmount.toStringAsFixed(2)}',
                icon: Icons.lock,
                isDisabled: _purchaseAmount <= 0,
                color: selectedUtil['color'],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAmount(Color color, double amount) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _purchaseAmount = amount;
          _amountController.text = amount.toString();
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Center(
          child: Text(
            'R$amount',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void _processPayment(Map<String, dynamic> utility) {
    // Show success dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 60,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Payment Successful!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'R${_purchaseAmount.toStringAsFixed(2)} ${utility['type']} purchased',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Meter: ${utility['meterNumber']}',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _selectedUtility = null;
                _amountController.clear();
                _purchaseAmount = 0;
              });
              // Navigate to home after successful payment
              Navigator.pushReplacementNamed(context, '/home');
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.green,
            ),
            child: const Text('GO TO HOME'),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentTransactions() {
    List<Map<String, dynamic>> transactions = [
      {
        'date': '15 Feb 2026',
        'description': 'Water Purchase',
        'amount': -50.00,
        'type': 'Water',
      },
      {
        'date': '14 Feb 2026',
        'description': 'Electricity Purchase',
        'amount': -100.00,
        'type': 'Electricity',
      },
      {
        'date': '10 Feb 2026',
        'description': 'Wallet Top-up',
        'amount': 500.00,
        'type': 'Top-up',
      },
      {
        'date': '01 Feb 2026',
        'description': 'Monthly Rent',
        'amount': -4500.00,
        'type': 'Rent',
      },
    ];

    return Column(
      children: transactions.map((transaction) {
        bool isCredit = transaction['amount'] > 0;
        Color amountColor = isCredit ? Colors.green : Colors.red;
        IconData icon = isCredit ? Icons.add_circle : Icons.remove_circle;
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: amountColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: amountColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction['description'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      transaction['date'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'R${transaction['amount'].abs().toStringAsFixed(2)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: amountColor,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _showTopUpDialog() {
    final TextEditingController topUpController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Top Up Wallet'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter amount to add to your wallet',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: topUpController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Amount (R)',
                prefixIcon: const Icon(Icons.attach_money),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              double amount = double.tryParse(topUpController.text) ?? 0;
              if (amount > 0) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('R$amount added to wallet'),
                    backgroundColor: Colors.green,
                  ),
                );
                // Here you would update the wallet balance
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            child: const Text('TOP UP'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }
}