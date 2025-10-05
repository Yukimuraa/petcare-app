import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _expiryMonthController = TextEditingController();
  final TextEditingController _expiryYearController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _billingAddressController = TextEditingController();
  final TextEditingController _billingCityController = TextEditingController();
  final TextEditingController _billingZipController = TextEditingController();
  
  String _selectedCardType = 'Visa';
  String _selectedPaymentMethod = 'Credit Card';
  bool _saveCardInfo = false;
  bool _billingSameAsShipping = true;
  double _totalAmount = 89.97; // Example total

  final List<String> _cardTypes = ['Visa', 'Mastercard', 'American Express', 'Discover'];
  final List<String> _paymentMethods = ['Credit Card', 'Debit Card', 'PayPal', 'Apple Pay', 'Google Pay'];

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryMonthController.dispose();
    _expiryYearController.dispose();
    _cvvController.dispose();
    _billingAddressController.dispose();
    _billingCityController.dispose();
    _billingZipController.dispose();
    super.dispose();
  }

  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  String? _validateCardNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Card number is required';
    }
    // Remove spaces and check if it's numeric
    String cleanValue = value.replaceAll(' ', '');
    if (cleanValue.length < 13 || cleanValue.length > 19) {
      return 'Card number must be 13-19 digits';
    }
    if (!RegExp(r'^\d+$').hasMatch(cleanValue)) {
      return 'Card number must contain only digits';
    }
    return null;
  }

  String? _validateExpiryMonth(String? value) {
    if (value == null || value.isEmpty) {
      return 'Month is required';
    }
    final month = int.tryParse(value);
    if (month == null || month < 1 || month > 12) {
      return 'Month must be 01-12';
    }
    return null;
  }

  String? _validateExpiryYear(String? value) {
    if (value == null || value.isEmpty) {
      return 'Year is required';
    }
    final year = int.tryParse(value);
    final currentYear = DateTime.now().year;
    if (year == null || year < currentYear || year > currentYear + 20) {
      return 'Year must be current year or later';
    }
    return null;
  }

  String? _validateCVV(String? value) {
    if (value == null || value.isEmpty) {
      return 'CVV is required';
    }
    if (value.length < 3 || value.length > 4) {
      return 'CVV must be 3-4 digits';
    }
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return 'CVV must contain only digits';
    }
    return null;
  }

  String? _validateZipCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'ZIP code is required';
    }
    if (value.length < 5) {
      return 'ZIP code must be at least 5 digits';
    }
    return null;
  }

  void _submitPayment() {
    if (_formKey.currentState!.validate()) {
      // Simulate payment processing
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(),
                SizedBox(width: 20),
                Text('Processing payment...'),
              ],
            ),
          );
        },
      );

      // Simulate payment success after 2 seconds
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.of(context).pop(); // Close loading dialog
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Payment successful!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacementNamed(context, '/home');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.payment,
                size: 80,
                color: Color(0xFF2196F3),
              ),
              const SizedBox(height: 20),
              const Text(
                'Complete Payment',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2196F3),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              // Payment Method Selection
              const Text(
                'Payment Method',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedPaymentMethod,
                decoration: const InputDecoration(
                  labelText: 'Select Payment Method',
                  prefixIcon: Icon(Icons.payment),
                ),
                items: _paymentMethods.map((String method) {
                  return DropdownMenuItem<String>(
                    value: method,
                    child: Text(method),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedPaymentMethod = newValue!;
                  });
                },
              ),
              const SizedBox(height: 20),
              // Card Information
              if (_selectedPaymentMethod.contains('Card'))
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Card Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedCardType,
                      decoration: const InputDecoration(
                        labelText: 'Card Type',
                        prefixIcon: Icon(Icons.credit_card),
                      ),
                      items: _cardTypes.map((String type) {
                        return DropdownMenuItem<String>(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedCardType = newValue!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _cardNumberController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Card Number',
                        prefixIcon: Icon(Icons.credit_card),
                        hintText: '1234 5678 9012 3456',
                      ),
                      validator: _validateCardNumber,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _cardHolderController,
                      decoration: const InputDecoration(
                        labelText: 'Cardholder Name',
                        prefixIcon: Icon(Icons.person),
                        hintText: 'Name on card',
                      ),
                      validator: (value) => _validateRequired(value, 'Cardholder name'),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _expiryMonthController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'MM',
                              prefixIcon: Icon(Icons.calendar_month),
                              hintText: '01',
                            ),
                            validator: _validateExpiryMonth,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _expiryYearController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'YYYY',
                              prefixIcon: Icon(Icons.calendar_today),
                              hintText: '2025',
                            ),
                            validator: _validateExpiryYear,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _cvvController,
                            keyboardType: TextInputType.number,
                            obscureText: true,
                            decoration: const InputDecoration(
                              labelText: 'CVV',
                              prefixIcon: Icon(Icons.security),
                              hintText: '123',
                            ),
                            validator: _validateCVV,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              // Billing Address
              const Text(
                'Billing Address',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: const Text('Same as shipping address'),
                value: _billingSameAsShipping,
                onChanged: (bool? value) {
                  setState(() {
                    _billingSameAsShipping = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              if (!_billingSameAsShipping) ...[
                const SizedBox(height: 16),
                TextFormField(
                  controller: _billingAddressController,
                  decoration: const InputDecoration(
                    labelText: 'Billing Address',
                    prefixIcon: Icon(Icons.home),
                    hintText: 'Enter billing address',
                  ),
                  validator: (value) => _billingSameAsShipping ? null : _validateRequired(value, 'Billing address'),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _billingCityController,
                        decoration: const InputDecoration(
                          labelText: 'City',
                          prefixIcon: Icon(Icons.location_city),
                          hintText: 'Enter city',
                        ),
                        validator: (value) => _billingSameAsShipping ? null : _validateRequired(value, 'City'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _billingZipController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'ZIP Code',
                          prefixIcon: Icon(Icons.pin_drop),
                          hintText: 'ZIP',
                        ),
                        validator: (value) => _billingSameAsShipping ? null : _validateZipCode(value),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 20),
              // Save Card Option
              if (_selectedPaymentMethod.contains('Card'))
                CheckboxListTile(
                  title: const Text('Save card information for future use'),
                  value: _saveCardInfo,
                  onChanged: (bool? value) {
                    setState(() {
                      _saveCardInfo = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              const SizedBox(height: 20),
              // Order Summary
              Card(
                color: Colors.blue[50],
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        'Order Summary',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Subtotal:'),
                          Text('\$79.99'),
                        ],
                      ),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Tax:'),
                          Text('\$6.40'),
                        ],
                      ),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Delivery:'),
                          Text('\$3.58'),
                        ],
                      ),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '\$${_totalAmount.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2196F3),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submitPayment,
                child: const Text(
                  'Complete Payment',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

