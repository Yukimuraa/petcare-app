# PetCare App - Veterinary & Grooming Booking System

A comprehensive Flutter mobile application for booking veterinary appointments, grooming sessions, and ordering pet supplies.

## Features

### 🏥 Veterinary Services
- **Appointment Booking**: Schedule vet check-ups, grooming, vaccinations, and emergency visits
- **Date & Time Pickers**: Easy selection of appointment times
- **Service Selection**: Choose from various veterinary services
- **Pet Information**: Track pet details and medical history

### 🐾 Pet Management
- **Pet Profiles**: Create detailed profiles for your pets
- **Document Upload**: Upload vaccination records and medical documents
- **Health Tracking**: Record vaccinations, medications, and allergies
- **Photo Management**: Add and manage pet photos

### 🛒 E-commerce
- **Pet Supplies**: Order food, toys, grooming products, and accessories
- **Shopping Cart**: Manage items with quantity controls
- **Order Tracking**: View order history and status
- **Delivery Options**: Choose from standard, express, or same-day delivery

### 💳 Payment System
- **Multiple Payment Methods**: Credit card, PayPal, Apple Pay, Google Pay
- **Secure Processing**: Validated payment forms with CVV protection
- **Billing Management**: Separate billing and shipping addresses
- **Order Summary**: Detailed cost breakdown

### 📊 Data Management
- **Form Validation**: Comprehensive input validation using GlobalKey<FormState>
- **Data Display**: View all submitted forms and data
- **Search & Filter**: Find specific records quickly
- **Local Storage**: Persistent data management

## Technical Implementation

### Form Handling Features (Third Activity Requirements)
1. ✅ **Simple Form**: TextFormField for username input
2. ✅ **Login Form**: Email and password fields with submit button
3. ✅ **Form Validation**: Email validation (@ symbol) and password requirements
4. ✅ **GlobalKey<FormState>**: Form state management and validation
5. ✅ **Multiple Input Types**: TextField, Checkbox, and Switch components
6. ✅ **Registration Form**: Name, email, password, and confirm password
7. ✅ **Dropdown Menu**: User role selection (Admin, User, Veterinarian, Groomer)
8. ✅ **Date & Time Pickers**: Appointment scheduling functionality
9. ✅ **Controller Usage**: TextField controller for text capture and display
10. ✅ **Data Storage**: Local list storage with form data display

### Architecture
- **Material Design 3**: Modern UI with consistent theming
- **Navigation**: Named routes for easy navigation
- **State Management**: StatefulWidget for form state
- **Validation**: Comprehensive form validation
- **Image Handling**: Online image integration using Unsplash API

### Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  image_picker: ^1.0.4
  intl: ^0.18.1
  shared_preferences: ^2.2.2
```

## Screens

1. **Home Screen**: Main dashboard with service cards
2. **Login Screen**: User authentication with background images
3. **Registration Screen**: User signup with role selection
4. **Appointment Booking**: Veterinary and grooming appointment scheduling
5. **Pet Profile**: Pet information management with document upload
6. **Order Screen**: Pet supplies e-commerce functionality
7. **Payment Screen**: Secure payment processing
8. **Data Display**: View and manage all submitted data
9. **Simple Form**: Demonstration of basic form handling

## Getting Started

1. **Prerequisites**:
   - Flutter SDK (>=3.0.0)
   - Dart SDK
   - Android Studio / VS Code

2. **Installation**:
   ```bash
   git clone <repository-url>
   cd petcare_app
   flutter pub get
   ```

3. **Run the App**:
   ```bash
   flutter run
   ```

## Usage

1. **Login/Register**: Create an account or login
2. **Book Appointments**: Schedule veterinary or grooming services
3. **Manage Pets**: Create pet profiles with medical information
4. **Order Supplies**: Browse and purchase pet products
5. **Make Payments**: Complete transactions securely
6. **View Data**: Access all your submitted information

## Form Validation Examples

### Email Validation
```dart
String? _validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'Email is required';
  }
  if (!value.contains('@')) {
    return 'Email must contain @';
  }
  return null;
}
```

### GlobalKey Usage
```dart
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

void _submitForm() {
  if (_formKey.currentState!.validate()) {
    // Process form
  }
}
```

## Online Images

The app uses high-quality images from Unsplash:
- Pet photos for profiles
- Service illustrations
- Product images for orders
- Background images for enhanced UI

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support, email support@petcareapp.com or create an issue in the repository.

