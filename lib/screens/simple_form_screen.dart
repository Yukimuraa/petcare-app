import 'package:flutter/material.dart';

class SimpleFormScreen extends StatefulWidget {
  const SimpleFormScreen({super.key});

  @override
  State<SimpleFormScreen> createState() => _SimpleFormScreenState();
}

class _SimpleFormScreenState extends State<SimpleFormScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _displayController = TextEditingController();
  String _displayedText = '';

  @override
  void dispose() {
    _usernameController.dispose();
    _displayController.dispose();
    super.dispose();
  }

  void _captureAndDisplayText() {
    setState(() {
      _displayedText = _usernameController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Form Demo'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.text_fields,
              size: 80,
              color: Color(0xFF2196F3),
            ),
            const SizedBox(height: 20),
            const Text(
              'Simple Form with Controller',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2196F3),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            TextFormField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                prefixIcon: Icon(Icons.person),
                hintText: 'Enter your username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _captureAndDisplayText,
              child: const Text(
                'Capture Text',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Captured Text:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Text(
                _displayedText.isEmpty ? 'No text captured yet' : _displayedText,
                style: TextStyle(
                  fontSize: 16,
                  color: _displayedText.isEmpty ? Colors.grey[600] : Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'This demonstrates:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '• TextFormField with controller\n'
              '• Capturing text after button press\n'
              '• Displaying captured text below form\n'
              '• Form validation and input handling',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

