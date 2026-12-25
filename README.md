# Flutter E-Commerce Assessment

Implementation of the requirements in the supplied Flutter Developer Assessment PDF.

## Requirements
- Flutter stable SDK
- Dart SDK compatible with the installed Flutter version
- Internet connection for product API

## Setup
1. Extract the project.
2. Run `flutter pub get`.
3. Run `flutter run`.

## Folder structure
- `app/`: application setup, navigation and theme
- `core/`: API client, Hive setup and reusable status widget
- `features/auth/`: persistent local sign-in state
- `features/home/`: home screen, categories, banner and product grid
- `features/products/`: product entity, API data source, repository and product UI
- `features/cart/`: cart state and local persistence
- `features/wishlist/`: wishlist local persistence
- `features/checkout/`: mock checkout and order success screen

## Architecture
Feature-first organization with a data/domain/presentation separation for products.
Provider is used for state management. Dio handles REST API calls. Hive stores cart,
wishlist and session state. GoRouter handles navigation.

## Packages
provider, dio, hive, hive_flutter, go_router, cached_network_image,
shared_preferences, connectivity_plus, shimmer, intl.

## API
Products and categories are loaded from `https://dummyjson.com`.
The API is used for product listing, product details, categories, search and category filtering.
The checkout is a mock flow, as required by the assessment.

## Assumptions
- The assessment does not specify an API provider, so DummyJSON is used for product data.
- Login is a local mock sign-in to demonstrate persistent login; it does not authenticate against a server.
- Payment is simulated. No real payment is processed.
- Product reviews are represented by the product rating because the selected API does not provide a full review feed in the product response.

## Deliverables
Create the APK with `flutter build apk --release`.
Capture screenshots from the running application and submit them with the Git repository.
