import 'package:flutter/material.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _specialInstructionsController = TextEditingController();
  
  String _selectedPaymentMethod = 'Credit Card';
  String _selectedDeliveryOption = 'Standard Delivery';
  bool _isGift = false;
  bool _isGiftWrapped = false;
  double _totalAmount = 0.0;

  final List<String> _paymentMethods = [
    'Credit Card',
    'Debit Card',
    'PayPal',
    'Apple Pay',
    'Google Pay'
  ];

  final List<String> _deliveryOptions = [
    'Standard Delivery (3-5 days)',
    'Express Delivery (1-2 days)',
    'Same Day Delivery',
    'Pickup at Store'
  ];

  final List<Map<String, dynamic>> _cartItems = [
    {
      'name': 'Premium Dog Food',
      'price': 29.99,
      'quantity': 1,
      'category': 'Food'
    },
    {
      'name': 'Cat Litter',
      'price': 15.99,
      'quantity': 2,
      'category': 'Supplies'
    },
    {
      'name': 'Dog Toys Set',
      'price': 24.99,
      'quantity': 1,
      'category': 'Toys'
    },
    {
      'name': 'Pet Shampoo',
      'price': 12.99,
      'quantity': 1,
      'category': 'Grooming'
    },
  ];

  @override
  void initState() {
    super.initState();
    _calculateTotal();
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _zipCodeController.dispose();
    _specialInstructionsController.dispose();
    super.dispose();
  }

  void _calculateTotal() {
    _totalAmount = 0.0;
    for (var item in _cartItems) {
      _totalAmount += item['price'] * item['quantity'];
    }
    // Add delivery fee
    if (_selectedDeliveryOption.contains('Express')) {
      _totalAmount += 9.99;
    } else if (_selectedDeliveryOption.contains('Same Day')) {
      _totalAmount += 19.99;
    }
    // Add gift wrap fee
    if (_isGiftWrapped) {
      _totalAmount += 4.99;
    }
  }

  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (value.length < 10) {
      return 'Phone number must be at least 10 digits';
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

  void _updateQuantity(int index, int newQuantity) {
    if (newQuantity > 0) {
      setState(() {
        _cartItems[index]['quantity'] = newQuantity;
        _calculateTotal();
      });
    }
  }

  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
      _calculateTotal();
    });
  }

  void _submitOrder() {
    if (_formKey.currentState!.validate()) {
      if (_cartItems.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Your cart is empty'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Simulate order success
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order placed successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pushNamed(context, '/payment');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Pet Supplies'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=100&h=100&fit=crop'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Order Pet Supplies',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2196F3),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              // Cart Items
              const Text(
                'Cart Items',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...List.generate(_cartItems.length, (index) {
                final item = _cartItems[index];
                String imageUrl = '';
                switch (item['name']) {
                  case 'Premium Dog Food':
                    imageUrl = 'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=80&h=80&fit=crop';
                    break;
                  case 'Cat Litter':
                    imageUrl = 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=80&h=80&fit=crop';
                    break;
                  case 'Dog Toys Set':
                    imageUrl = 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=80&h=80&fit=crop';
                    break;
                  case 'Pet Shampoo':
                    imageUrl = 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=80&h=80&fit=crop';
                    break;
                }

                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage(imageUrl),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                '\$${item['price'].toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: Color(0xFF2196F3),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Category: ${item['category']}',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => _updateQuantity(index, item['quantity'] - 1),
                              icon: const Icon(Icons.remove),
                            ),
                            Text(
                              '${item['quantity']}',
                              style: const TextStyle(fontSize: 16),
                            ),
                            IconButton(
                              onPressed: () => _updateQuantity(index, item['quantity'] + 1),
                              icon: const Icon(Icons.add),
                            ),
                            IconButton(
                              onPressed: () => _removeItem(index),
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 20),
              // Customer Information
              const Text(
                'Customer Information',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _customerNameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                  hintText: 'Enter your full name',
                ),
                validator: (value) => _validateRequired(value, 'Full name'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone),
                  hintText: 'Enter your phone number',
                ),
                validator: _validatePhone,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  labelText: 'Address',
                  prefixIcon: Icon(Icons.home),
                  hintText: 'Enter your address',
                ),
                validator: (value) => _validateRequired(value, 'Address'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _cityController,
                      decoration: const InputDecoration(
                        labelText: 'City',
                        prefixIcon: Icon(Icons.location_city),
                        hintText: 'Enter city',
                      ),
                      validator: (value) => _validateRequired(value, 'City'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _zipCodeController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'ZIP Code',
                        prefixIcon: Icon(Icons.pin_drop),
                        hintText: 'ZIP',
                      ),
                      validator: _validateZipCode,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Delivery Options
              const Text(
                'Delivery Options',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedDeliveryOption,
                decoration: const InputDecoration(
                  labelText: 'Delivery Method',
                  prefixIcon: Icon(Icons.local_shipping),
                ),
                items: _deliveryOptions.map((String option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedDeliveryOption = newValue!;
                    _calculateTotal();
                  });
                },
              ),
              const SizedBox(height: 20),
              // Payment Method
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
                  labelText: 'Payment Method',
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
              // Gift Options
              const Text(
                'Gift Options',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: const Text('This is a gift'),
                value: _isGift,
                onChanged: (bool? value) {
                  setState(() {
                    _isGift = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                title: const Text('Gift wrap (+ \$4.99)'),
                value: _isGiftWrapped,
                onChanged: (bool? value) {
                  setState(() {
                    _isGiftWrapped = value ?? false;
                    _calculateTotal();
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _specialInstructionsController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Special Instructions',
                  prefixIcon: Icon(Icons.note),
                  hintText: 'Any special delivery instructions...',
                ),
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Subtotal:'),
                          Text('\$${(_totalAmount - (_isGiftWrapped ? 4.99 : 0) - (_selectedDeliveryOption.contains('Express') ? 9.99 : _selectedDeliveryOption.contains('Same Day') ? 19.99 : 0)).toStringAsFixed(2)}'),
                        ],
                      ),
                      if (_isGiftWrapped)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Gift Wrap:'),
                            const Text('\$4.99'),
                          ],
                        ),
                      if (_selectedDeliveryOption.contains('Express'))
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Express Delivery:'),
                            const Text('\$9.99'),
                          ],
                        ),
                      if (_selectedDeliveryOption.contains('Same Day'))
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Same Day Delivery:'),
                            const Text('\$19.99'),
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
                onPressed: _submitOrder,
                child: const Text(
                  'Place Order',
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
