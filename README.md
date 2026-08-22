

https://github.com/user-attachments/assets/2ed19754-b3cc-4747-85a0-7dcc75f74a6d

# E-Commerce Mobile App

A cross-platform e-commerce mobile application built with Flutter and Dart.

The application provides a complete shopping experience with product browsing, product details, cart management, shipping address selection, payment method selection, order review, and order confirmation.

The project is structured as a Flutter application with reusable widgets, data models, product data, application theming, and dedicated screens for each major part of the shopping flow.

---

## Overview

This project demonstrates how to build a modern e-commerce application using Flutter with a clean and modular project structure.

The application includes:

* Product browsing
* Product details
* Shopping cart
* Quantity management
* Checkout flow
* Shipping address
* Payment method selection
* Order review
* Order confirmation
* Reusable UI components
* Custom application theme
* Local product data
* Cross-platform Flutter support

The repository currently uses local dummy product data rather than a remote backend or external e-commerce API.

---

## Features

### Product Browsing

The home screen provides the main product browsing experience.

Users can explore products and navigate to individual product details.

### Product Details

Users can open a dedicated product details screen to view information about a selected product.

Source:

[`lib/screens/product/product_details_screen.dart`](lib/screens/product/product_details_screen.dart)

### Shopping Cart

The cart screen provides functionality for reviewing products that have been added to the cart.

Source:

[`lib/screens/cart/cart_screen.dart`](lib/screens/cart/cart_screen.dart)

### Checkout

The application provides a multi-step checkout flow consisting of:

1. Shipping address
2. Payment method
3. Order review
4. Order confirmation

Source:

[`lib/screens/checkout/`](lib/screens/checkout/)

### Order Confirmation

After completing the checkout flow, users are presented with an order success screen.

Source:

[`lib/screens/checkout/order_success_screen.dart`](lib/screens/checkout/order_success_screen.dart)

### Reusable Components

Reusable UI components are organized under the `widgets` directory to keep the application UI modular and maintainable.

---

## Application Flow

The main shopping flow can be represented as:

```text
Home
  |
  v
Product Details
  |
  v
Add to Cart
  |
  v
Cart
  |
  v
Shipping Address
  |
  v
Payment Method
  |
  v
Order Review
  |
  v
Order Success
```

---

## Tech Stack

### Frontend

* Flutter
* Dart
* Material Design
* Cupertino Icons

### Development

* Flutter SDK
* Dart SDK
* Flutter Test
* Flutter Lints

The project currently targets Dart SDK `^3.11.5` and uses Flutter's Material Design support.

---

## Project Structure

```text
ecommerce-mobile-app/
│
├── android/
├── ios/
├── linux/
├── macos/
├── web/
├── windows/
│
├── lib/
│   ├── core/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   │
│   ├── data/
│   │   └── dummy_products.dart
│   │
│   ├── models/
│   │   └── product_model.dart
│   │
│   ├── screens/
│   │   ├── cart/
│   │   │   └── cart_screen.dart
│   │   │
│   │   ├── checkout/
│   │   │   ├── order_review_screen.dart
│   │   │   ├── order_success_screen.dart
│   │   │   ├── payment_method_screen.dart
│   │   │   └── shipping_address_screen.dart
│   │   │
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   │
│   │   └── product/
│   │       └── product_details_screen.dart
│   │
│   ├── widgets/
│   │   └── ...
│   │
│   └── main.dart
│
├── test/
├── .gitignore
├── .metadata
├── analysis_options.yaml
├── pubspec.lock
├── pubspec.yaml
├── README.md
└── ecommerce-mobile-app-demo.mov
```

The current repository includes Flutter platform directories for Android, iOS, Linux, macOS, Web, and Windows.

---

## Directory Overview

| Directory     | Purpose                                         |
| ------------- | ----------------------------------------------- |
| `lib/core`    | Application-wide colors and theme configuration |
| `lib/data`    | Local application data and dummy products       |
| `lib/models`  | Data models used throughout the application     |
| `lib/screens` | Main application screens and user flows         |
| `lib/widgets` | Reusable UI components                          |
| `test`        | Flutter test files                              |
| `android`     | Android-specific Flutter project files          |
| `ios`         | iOS-specific Flutter project files              |
| `linux`       | Linux-specific Flutter project files            |
| `macos`       | macOS-specific Flutter project files            |
| `web`         | Web-specific Flutter project files              |
| `windows`     | Windows-specific Flutter project files          |

---

## Core Architecture

The application follows a simple feature-oriented structure.

```text
                 Flutter Application
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
        Core           Data           Models
          |              |              |
          |              |              |
          +--------------+--------------+
                         |
                         v
                      Screens
                         |
                         v
                      Widgets
```

### Core

The `core` directory contains application-wide configuration such as colors and themes.

Current files include:

```text
lib/core/
├── app_colors.dart
└── app_theme.dart
```

### Data

The `data` directory currently contains local dummy product information.

```text
lib/data/
└── dummy_products.dart
```

### Models

The `models` directory contains the application's product model.

```text
lib/models/
└── product_model.dart
```

### Screens

The main application screens are organized by feature:

```text
lib/screens/
├── cart/
├── checkout/
├── home/
└── product/
```

---

## Getting Started

### Prerequisites

Before running the project, install:

* Flutter
* Dart
* Android Studio for Android development
* Xcode for iOS development on macOS
* An Android emulator or physical Android device
* An iOS simulator or physical iOS device for iOS development

You can verify your Flutter installation with:

```bash
flutter --version
```

Run Flutter's environment diagnostics:

```bash
flutter doctor
```

---

## Clone the Repository

```bash
git clone https://github.com/shrinjoy979/ecommerce-mobile-app.git
```

Navigate into the project:

```bash
cd ecommerce-mobile-app
```

---

## Install Dependencies

Run:

```bash
flutter pub get
```

The project's dependencies are defined in `pubspec.yaml`. The current project includes Flutter, `cupertino_icons`, `flutter_test`, and `flutter_lints`.

---

## Run the Application

To run the application on an available Flutter device:

```bash
flutter run
```

To see available devices:

```bash
flutter devices
```

You can then specify a particular device:

```bash
flutter run -d <device-id>
```

---

## Run on Android

Start an Android emulator or connect an Android device.

Then run:

```bash
flutter run -d android
```

Alternatively, select the Android device from your IDE and run the application.

---

## Run on iOS

On macOS with Xcode installed:

```bash
flutter run -d ios
```

You can also launch the application using an iOS simulator from Xcode or your IDE.

---

## Run on Web

The repository includes a Flutter Web target.

Run:

```bash
flutter run -d chrome
```

---

## Build the Application

### Android APK

```bash
flutter build apk
```

### Android App Bundle

```bash
flutter build appbundle
```

### iOS

```bash
flutter build ios
```

### Web

```bash
flutter build web
```

### macOS

```bash
flutter build macos
```

### Windows

```bash
flutter build windows
```

### Linux

```bash
flutter build linux
```

---

## Testing

Run the Flutter test suite with:

```bash
flutter test
```

The project includes a `test` directory for Flutter tests.

For static analysis:

```bash
flutter analyze
```

To format the Dart code:

```bash
dart format .
```

---

## Demo

A demonstration video is included in the repository:

[`ecommerce-mobile-app-demo.mov`](ecommerce-mobile-app-demo.mov)

You can open the video directly from the repository to see the application's user interface and shopping flow.

---

## Current Data Source

The application currently uses local dummy product data.

```text
lib/data/dummy_products.dart
```

There is currently no remote backend, database, authentication service, or payment gateway configured in the project.

This makes the project suitable for demonstrating the frontend and user experience of an e-commerce application without requiring a backend service.

---

## Checkout Flow

The checkout process is divided into separate screens:

### Shipping Address

Users provide their delivery information.

```text
lib/screens/checkout/shipping_address_screen.dart
```

### Payment Method

Users select their preferred payment method.

```text
lib/screens/checkout/payment_method_screen.dart
```

### Order Review

Users review their order before completing the purchase.

```text
lib/screens/checkout/order_review_screen.dart
```

### Order Success

After completing the order flow, the application displays the order confirmation screen.

```text
lib/screens/checkout/order_success_screen.dart
```

The four screens are currently grouped under the checkout feature.

---

## Development Guidelines

When adding new functionality, consider keeping the code organized according to the existing project structure.

### Add a new screen

Place feature-specific screens under:

```text
lib/screens/
```

### Add a reusable component

Place reusable widgets under:

```text
lib/widgets/
```

### Add a new model

Place application data models under:

```text
lib/models/
```

### Add local data

Place static or mock data under:

```text
lib/data/
```

### Add application-wide styling

Place shared colors and theme configuration under:

```text
lib/core/
```

This structure keeps UI, data, models, and application configuration separated.

---

## Future Improvements

Possible future improvements include:

* [ ] Connect the application to a backend API
* [ ] Add user authentication
* [ ] Add user registration and login
* [ ] Add persistent shopping cart storage
* [ ] Add product search
* [ ] Add product categories
* [ ] Add product filtering and sorting
* [ ] Add wishlist functionality
* [ ] Add product reviews and ratings
* [ ] Add order history
* [ ] Add real-time inventory
* [ ] Add payment gateway integration
* [ ] Add address persistence
* [ ] Add push notifications
* [ ] Add remote product images
* [ ] Add pagination
* [ ] Add loading and error states
* [ ] Add unit tests
* [ ] Add widget tests
* [ ] Add integration tests
* [ ] Add CI/CD
* [ ] Publish Android application
* [ ] Publish iOS application

---

## Limitations

This project is currently focused on the frontend experience.

The following production features are not currently connected to external services:

* Authentication
* Backend APIs
* Database
* Payment processing
* Remote product catalog
* Order persistence
* User account management
* Inventory management

Product information is currently provided through local application data.

---

## Contributing

Contributions and improvements are welcome.

To contribute:

1. Fork the repository.
2. Create a feature branch.

```bash
git checkout -b feature/your-feature
```

3. Make your changes.
4. Format the code.

```bash
dart format .
```

5. Run the analyzer.

```bash
flutter analyze
```

6. Run the tests.

```bash
flutter test
```

7. Commit your changes.

```bash
git commit -m "Add your feature"
```

8. Push your branch.

```bash
git push origin feature/your-feature
```

9. Open a Pull Request.

---

## License

No explicit license file is currently present in the repository.

If you intend to distribute or allow others to reuse the project, consider adding an appropriate open-source license.

---

## Author

**Shrinjoy Saha**

GitHub: [@shrinjoy979](https://github.com/shrinjoy979)

---

## Repository

[GitHub Repository](https://github.com/shrinjoy979/ecommerce-mobile-app)

---

If you find this project useful, consider giving the repository a star on GitHub.
