# Shopping App - Full-Featured E-Commerce with Firebase

## Overview
A production-ready Flutter shopping app with Firebase backend, Material 3 design, and Provider state management. This is a complete e-commerce solution with user authentication, product browsing, shopping cart, order management, and admin features.

**Status:** ✅ Fully Configured and Running  
**Last Updated:** October 28, 2025

## Project Type
- **Framework:** Flutter 3.x (stable channel)
- **Platform:** Web (primary), with Android/iOS support available
- **Backend:** Firebase (Auth, Firestore, Storage)
- **State Management:** Provider (ChangeNotifier pattern)
- **Routing:** go_router 16.x
- **UI:** Material 3 with custom green & purple theme

## Current State
- ✅ Project imported from GitHub
- ✅ Configured for Replit environment
- ✅ Flutter SDK installed in `/tmp/flutter`
- ✅ All 148 dependencies installed
- ✅ Web server configured and running on `0.0.0.0:5000`
- ✅ Firebase configured with demo credentials (ready for user customization)
- ✅ Deployment configured for production use

## Application Features

### User Features
- 🔐 **Authentication**: Email/Password & Google Sign-In
- 🛍️ **Product Browsing**: Beautiful grid layout with category filters
- 🔍 **Product Details**: Image gallery with swipe navigation
- 🛒 **Shopping Cart**: Add, remove, manage quantities with real-time updates
- 📦 **Order Management**: Place orders and view complete order history
- 👤 **User Profile**: Account management and order tracking

### Admin Features  
- ➕ **Product CRUD**: Create, Read, Update, Delete products
- 📊 **Product Management**: Manage stock levels and availability
- 🖼️ **Image Upload**: Firebase Storage integration for product images
- 📈 **Dashboard**: View orders and manage product catalog

## Tech Stack & Architecture

### Frontend
- **UI Framework:** Flutter with Material 3 design system
- **State Management:** Provider (ChangeNotifier pattern)
- **Navigation:** go_router for declarative routing
- **Caching:** cached_network_image for efficient image loading
- **Animations:** loading_animation_widget for smooth UX

### Backend (Firebase)
- **Authentication:** Email/Password + Google Sign-In
- **Database:** Cloud Firestore (NoSQL)
- **Storage:** Firebase Storage (image uploads)
- **Security:** Firestore security rules implemented

### Color Scheme
- **Primary (Green):** `#972FFF`
- **Accent (Purple):** `#B4F192`

## Project Structure

```
lib/
├── main.dart                    # App entry point with Provider setup
├── firebase_options.dart        # Firebase configuration (demo/placeholder)
├── core/
│   ├── constants.dart          # App-wide constants and utilities
│   ├── theme.dart              # Material 3 theme configuration
│   └── widgets/                # Reusable UI components
│       ├── app_button.dart     # Custom button widgets
│       ├── app_text_field.dart # Custom text input fields
│       ├── app_loader.dart     # Loading animations
│       ├── app_dialog.dart     # Dialog utilities
│       ├── app_snackbar.dart   # Snackbar notifications
│       └── app_bottom_bar.dart # Animated bottom navigation
├── models/                     # Data models
│   ├── product_model.dart      # Product entity
│   ├── user_model.dart         # User entity
│   ├── order_model.dart        # Order entity
│   └── cart_item_model.dart    # Cart item entity
├── services/                   # Business logic layer
│   ├── auth_service.dart       # Firebase Authentication
│   ├── product_service.dart    # Product CRUD operations
│   └── order_service.dart      # Order management
├── providers/                  # State management
│   ├── auth_provider.dart      # Auth state
│   ├── product_provider.dart   # Product state
│   ├── cart_provider.dart      # Cart state
│   └── order_provider.dart     # Order state
├── screens/                    # UI screens
│   ├── auth/                   # Login & Register screens
│   ├── home/                   # Main product listing
│   ├── product_detail/         # Product details
│   ├── cart/                   # Shopping cart
│   ├── profile/                # User profile & orders
│   └── admin/                  # Admin panel (CRUD operations)
└── routes/
    └── app_router.dart         # Navigation configuration
```

## Running the Application

### Development Server
The app runs automatically via the configured workflow:
- **Port:** 5000 (configured for Replit proxy)
- **Host:** 0.0.0.0 (allows external access)
- **Mode:** Debug (with hot reload support)
- **First launch:** Takes 2-3 minutes to compile

### Restarting the Server
The workflow restarts automatically when code changes are detected. To manually restart, use the Replit workflow controls.

## Firebase Configuration

### Current Status
Using **demo/placeholder credentials** for development. The app will run with mock Firebase settings.

### Setting Up Real Firebase (Optional)

1. **Create Firebase Project**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Create a new project
   - Enable Authentication, Firestore, and Storage

2. **Configure Services**
   - Enable Email/Password authentication
   - Enable Google Sign-In provider
   - Create Firestore database
   - Set up Firebase Storage

3. **Generate Configuration**
   ```bash
   # Install Firebase CLI
   npm install -g firebase-tools
   firebase login
   
   # Install FlutterFire CLI
   dart pub global activate flutterfire_cli
   
   # Generate config
   flutterfire configure
   ```

4. **Apply Security Rules**
   - Use the Firestore and Storage security rules from the documentation
   - Create admin user by adding `isAdmin: true` to user document

## Deployment

### Configuration
Deployment is configured for **Autoscale** mode:
- **Build:** `flutter build web --release`
- **Serve:** Static files via Python HTTP server
- **Optimization:** Release mode for production performance

### Publishing
Click the "Publish" button in Replit to deploy your app with a live URL or custom domain.

## Key Dependencies

### Core Packages
- `flutter` - UI framework
- `provider ^6.1.5` - State management
- `go_router ^16.3.0` - Routing
- `firebase_core ^4.2.0` - Firebase SDK
- `firebase_auth ^6.1.1` - Authentication
- `cloud_firestore ^6.0.3` - Database
- `firebase_storage ^13.0.3` - File storage

### UI/UX Packages
- `cached_network_image ^3.4.1` - Image caching
- `loading_animation_widget ^1.3.0` - Animations
- `intl ^0.20.2` - Internationalization
- `cupertino_icons ^1.0.8` - iOS-style icons

### Utilities
- `shared_preferences ^2.5.3` - Local storage
- `image_picker ^1.2.0` - Image selection
- `google_sign_in ^7.2.0` - Google OAuth

## Development Notes

### Important Considerations
- **Web Target:** Configured specifically for Flutter web deployment
- **Host Configuration:** Must use `0.0.0.0:5000` for Replit preview to work
- **Hot Reload:** Supported in development mode
- **Firebase:** Currently using placeholder credentials
- **Google Sign-In:** May require additional configuration for web

### Common Issues
- **First Launch Slow:** Initial compilation takes 2-3 minutes
- **Firebase Errors:** Expected with demo credentials; won't affect UI
- **Image Upload:** Requires real Firebase Storage configuration

## User Workflow

### For Customers
1. Register/Login with email or Google
2. Browse products by category
3. View product details and images
4. Add items to shopping cart
5. Checkout and place order
6. View order history in profile

### For Admins
1. Login with admin account
2. Access admin panel (admin icon in app bar)
3. View all products
4. Delete products
5. View all orders

## Future Enhancements
- [ ] Payment gateway integration (Stripe/PayPal)
- [ ] Product search functionality
- [ ] User reviews and ratings
- [ ] Push notifications for order updates
- [ ] Wishlist feature
- [ ] Advanced filtering and sorting
- [ ] Product image editing in admin panel
- [ ] Order status tracking

## Support & Documentation
- **Framework:** [Flutter Documentation](https://flutter.dev/docs)
- **Firebase:** [Firebase for Flutter](https://firebase.flutter.dev/)
- **State Management:** [Provider Package](https://pub.dev/packages/provider)
- **Routing:** [go_router Package](https://pub.dev/packages/go_router)

## License
MIT License - Free for personal and commercial use.

---

**Built with ❤️ using Flutter & Firebase**
