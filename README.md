# Flutter E-Commerce Application

A Flutter-based E-Commerce application developed as part of a Flutter Developer Assessment. The application provides product browsing, search, filtering, sorting, product details, cart management, wishlist, and a mock checkout flow.

## Features

- **Authentication:** Local mock login with persistent session.
- **Home:** Product categories, banner carousel, product grid, and search.
- **Product Listing:** Product images, prices, ratings, discounts, pagination, and pull-to-refresh.
- **Product Details:** Product images, descriptions, specifications, ratings, and reviews.
- **Cart:** Add and remove products, update quantities, and calculate totals.
- **Wishlist:** Add and remove favourite products.
- **Checkout:** Shipping address, payment method, order summary, and order success screen.
- **Offline Support:** Local persistence for cart and wishlist.
- **UI States:** Loading, empty, and error handling.

## Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Programming language |
| Provider | State management |
| Dio | REST API integration |
| Hive | Local database and offline storage |
| SharedPreferences | Persistent login session |
| GoRouter | Application navigation |
| CachedNetworkImage | Product image caching |
| Shimmer | Loading skeleton UI |
| Connectivity Plus | Network connectivity status |
| Intl | Currency and date formatting |

## Project Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android SDK
- Git

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/flutter-ecommerce-assessment.git
```

### 2. Navigate to the project

```bash
cd flutter-ecommerce-assessment
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Check the Flutter environment

```bash
flutter doctor
```

### 5. Run the application

```bash
flutter run
```

To run on a specific connected Android device:

```bash
flutter devices
flutter run -d DEVICE_ID
```

### 6. Build APK

```bash
flutter build apk --release
```

Generated APK:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Folder Structure

```text
lib/
│
├── main.dart
│
├── app/
│   ├── app.dart
│   └── theme/
│       └── app_theme.dart
│
├── core/
│   ├── database/
│   │   └── hive_service.dart
│   ├── network/
│   │   └── dio_client.dart
│   └── widgets/
│
└── features/
    ├── auth/
    │   └── presentation/
    │       ├── providers/
    │       └── screens/
    │
    ├── products/
    │   ├── data/
    │   │   ├── datasources/
    │   │   └── repositories/
    │   ├── domain/
    │   │   ├── entities/
    │   │   └── repositories/
    │   └── presentation/
    │       ├── providers/
    │       └── screens/
    │
    ├── cart/
    │   └── presentation/
    │       └── providers/
    │
    ├── wishlist/
    │   └── presentation/
    │       └── providers/
    │
    └── checkout/
        └── presentation/
            └── providers/
```

## Architecture

The application follows a feature-based structure with Clean Architecture principles, separating responsibilities into data, domain, and presentation layers where applicable.

### 1. Presentation Layer

- Contains screens and UI components.
- Uses Provider for state management.
- Displays loading, success, empty, and error states.
- Handles user interactions.

### 2. Domain Layer

- Contains business entities.
- Defines repository contracts.
- Keeps business rules independent of external data sources.

### 3. Data Layer

- Handles REST API communication through Dio.
- Implements repository interfaces.
- Retrieves and maps remote data into application models.

### Core Layer

Contains shared application services such as:

- API client configuration.
- Hive database initialization.
- Reusable widgets and common utilities.

### State Management

Provider and ChangeNotifier are used to manage application state.

Separate providers handle authentication, products, cart, wishlist, and checkout functionality.

## API Integration

Product data is retrieved from the DummyJSON API.

Base URL:

```text
https://dummyjson.com
```

The Dio client handles HTTP requests and API communication.

## Local Storage

- **Hive:** Stores cart and wishlist data locally.
- **SharedPreferences:** Maintains the local authentication session.

## Assumptions and Limitations

1. Authentication is implemented as a local mock flow. No production authentication backend is connected.
2. Checkout is a mock process. No real payment gateway or payment transaction is integrated.
3. Shipping address and payment method are handled within the application's checkout flow.
4. Product information is retrieved from the DummyJSON public API.
5. Cart and wishlist data are stored locally using Hive.
6. Internet connectivity is required to retrieve remote product data.
7. Product availability and prices depend on the external API response.
8. This project is intended for assessment and demonstration purposes, not as a production-ready commerce platform.

## Error Handling

The application handles common scenarios such as:

- Network connectivity issues.
- API request failures and timeouts.
- Invalid or unexpected API responses.
- Empty product results.
- Loading states while retrieving data.

## Packages

Dependencies are maintained in `pubspec.yaml`. Run the following command to install them:

