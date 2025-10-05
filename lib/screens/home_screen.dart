import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PetCare App'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=400&h=200&fit=crop'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Welcome to PetCare!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Choose a service:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildServiceCard(
                    context,
                    'Book Appointment',
                    Icons.calendar_today,
                    Colors.blue,
                    '/appointment',
                  ),
                  _buildServiceCard(
                    context,
                    'Pet Profile',
                    Icons.pets,
                    Colors.green,
                    '/pet-profile',
                  ),
                  _buildServiceCard(
                    context,
                    'Order Supplies',
                    Icons.shopping_cart,
                    Colors.orange,
                    '/order',
                  ),
                  _buildServiceCard(
                    context,
                    'Payment',
                    Icons.payment,
                    Colors.purple,
                    '/payment',
                  ),
                  _buildServiceCard(
                    context,
                    'View Data',
                    Icons.list_alt,
                    Colors.teal,
                    '/data-display',
                  ),
                  _buildServiceCard(
                    context,
                    'Simple Form',
                    Icons.text_fields,
                    Colors.indigo,
                    '/simple-form',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    String route,
  ) {
    String imageUrl = '';
    switch (title) {
      case 'Book Appointment':
        imageUrl = 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=200&h=150&fit=crop';
        break;
      case 'Pet Profile':
        imageUrl = 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=200&h=150&fit=crop';
        break;
      case 'Order Supplies':
        imageUrl = 'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=200&h=150&fit=crop';
        break;
      case 'Payment':
        imageUrl = 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=200&h=150&fit=crop';
        break;
      case 'View Data':
        imageUrl = 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=200&h=150&fit=crop';
        break;
      case 'Simple Form':
        imageUrl = 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=200&h=150&fit=crop';
        break;
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: [
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Icon(
                    icon,
                    size: 32,
                    color: color,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
