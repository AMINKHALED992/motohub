# MotoHub

MotoHub is a Flutter application for browsing motorcycle specifications.

## Features

- Login screen with form validation.
- Protected navigation using go_router.
- Motorcycle data from a real API using Dio.
- Motorcycle specifications:
  - Engine CC
  - Cylinders
  - Horsepower
  - Top speed
- Search motorcycles by brand or model.
- Motorcycle details screen.
- Add custom motorcycles.
- Favorites saved locally using shared_preferences.
- Local motorcycle images.
- Loading, error, empty, and retry states.
- Riverpod state management.
- Responsive Material 3 UI.

## Packages

- go_router
- dio
- shared_preferences
- flutter_riverpod

## Run the project

```bash
flutter pub get
flutter run --dart-define-from-file=secrets.json