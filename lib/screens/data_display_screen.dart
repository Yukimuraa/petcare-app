import 'package:flutter/material.dart';

class DataDisplayScreen extends StatefulWidget {
  const DataDisplayScreen({super.key});

  @override
  State<DataDisplayScreen> createState() => _DataDisplayScreenState();
}

class _DataDisplayScreenState extends State<DataDisplayScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _searchQuery = '';

  final List<String> _categories = ['All', 'Appointments', 'Pet Profiles', 'Orders', 'Payments'];

  // Sample data - in a real app, this would come from a database
  final List<Map<String, dynamic>> _appointments = [
    {
      'id': 'APT001',
      'petName': 'Buddy',
      'service': 'Veterinary Check-up',
      'date': '2024-01-15',
      'time': '10:00 AM',
      'status': 'Confirmed',
      'owner': 'John Doe',
      'phone': '555-0123',
    },
    {
      'id': 'APT002',
      'petName': 'Whiskers',
      'service': 'Grooming',
      'date': '2024-01-16',
      'time': '2:00 PM',
      'status': 'Pending',
      'owner': 'Jane Smith',
      'phone': '555-0456',
    },
  ];

  final List<Map<String, dynamic>> _petProfiles = [
    {
      'id': 'PET001',
      'name': 'Buddy',
      'species': 'Dog',
      'breed': 'Golden Retriever',
      'age': 3,
      'gender': 'Male',
      'weight': 25.5,
      'vaccinated': true,
      'owner': 'John Doe',
    },
    {
      'id': 'PET002',
      'name': 'Whiskers',
      'species': 'Cat',
      'breed': 'Persian',
      'age': 2,
      'gender': 'Female',
      'weight': 4.2,
      'vaccinated': true,
      'owner': 'Jane Smith',
    },
  ];

  final List<Map<String, dynamic>> _orders = [
    {
      'id': 'ORD001',
      'customer': 'John Doe',
      'items': 'Premium Dog Food, Dog Toys Set',
      'total': 54.98,
      'status': 'Delivered',
      'date': '2024-01-10',
    },
    {
      'id': 'ORD002',
      'customer': 'Jane Smith',
      'items': 'Cat Litter, Pet Shampoo',
      'total': 28.98,
      'status': 'Processing',
      'date': '2024-01-12',
    },
  ];

  final List<Map<String, dynamic>> _payments = [
    {
      'id': 'PAY001',
      'customer': 'John Doe',
      'amount': 54.98,
      'method': 'Credit Card',
      'status': 'Completed',
      'date': '2024-01-10',
    },
    {
      'id': 'PAY002',
      'customer': 'Jane Smith',
      'amount': 28.98,
      'method': 'PayPal',
      'status': 'Pending',
      'date': '2024-01-12',
    },
  ];

  List<Map<String, dynamic>> get _filteredData {
    List<Map<String, dynamic>> data = [];
    
    switch (_selectedCategory) {
      case 'Appointments':
        data = _appointments;
        break;
      case 'Pet Profiles':
        data = _petProfiles;
        break;
      case 'Orders':
        data = _orders;
        break;
      case 'Payments':
        data = _payments;
        break;
      default:
        data = [..._appointments, ..._petProfiles, ..._orders, ..._payments];
    }

    if (_searchQuery.isNotEmpty) {
      data = data.where((item) {
        return item.values.any((value) =>
            value.toString().toLowerCase().contains(_searchQuery.toLowerCase()));
      }).toList();
    }

    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Display'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    labelText: 'Search',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    prefixIcon: Icon(Icons.category),
                  ),
                  items: _categories.map((String category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedCategory = newValue!;
                    });
                  },
                ),
              ],
            ),
          ),
          // Data Display
          Expanded(
            child: _filteredData.isEmpty
                ? const Center(
                    child: Text(
                      'No data found',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredData.length,
                    itemBuilder: (context, index) {
                      final item = _filteredData[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'ID: ${item['id']}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2196F3),
                                    ),
                                  ),
                                  if (item['status'] != null)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: _getStatusColor(item['status']),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        item['status'],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              ...item.entries
                                  .where((entry) => entry.key != 'id' && entry.key != 'status')
                                  .map((entry) => Padding(
                                        padding: const EdgeInsets.only(bottom: 4),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 120,
                                              child: Text(
                                                '${_formatKey(entry.key)}:',
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                entry.value.toString(),
                                                style: TextStyle(
                                                  color: Colors.grey[700],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  String _formatKey(String key) {
    switch (key) {
      case 'petName':
        return 'Pet Name';
      case 'owner':
        return 'Owner';
      case 'customer':
        return 'Customer';
      case 'phone':
        return 'Phone';
      case 'service':
        return 'Service';
      case 'date':
        return 'Date';
      case 'time':
        return 'Time';
      case 'name':
        return 'Name';
      case 'species':
        return 'Species';
      case 'breed':
        return 'Breed';
      case 'age':
        return 'Age';
      case 'gender':
        return 'Gender';
      case 'weight':
        return 'Weight';
      case 'vaccinated':
        return 'Vaccinated';
      case 'items':
        return 'Items';
      case 'total':
        return 'Total';
      case 'amount':
        return 'Amount';
      case 'method':
        return 'Method';
      default:
        return key;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
      case 'completed':
      case 'delivered':
        return Colors.green;
      case 'pending':
      case 'processing':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
