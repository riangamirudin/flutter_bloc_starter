# Flutter BLoC Starter - Clean Architecture

Starter template untuk Flutter project dengan Clean Architecture dan BLoC pattern.

## 🏗️ Struktur Proyek

Proyek ini menggunakan Clean Architecture dengan 3 layer utama:

- **Domain Layer**: Business logic, entities, use cases, repository interfaces
- **Data Layer**: Data sources, models, repository implementations
- **Presentation Layer**: UI, BLoC, pages, widgets

Lihat [ARCHITECTURE.md](./ARCHITECTURE.md) untuk dokumentasi lengkap tentang struktur folder.

## 🚀 Getting Started

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Generate Code (Optional)

Untuk menggunakan code generation (JSON serialization, dependency injection):

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

**Catatan**: Saat ini proyek sudah bisa dijalankan tanpa build_runner karena menggunakan implementasi manual. Setelah menjalankan build_runner, uncomment bagian yang sesuai di file-file berikut:

- `lib/features/example/data/models/example_model.dart` - Uncomment `part 'example_model.g.dart'`
- `lib/core/di/injection_container.dart` - Uncomment `getIt.init()` dan hapus registrasi manual

### 3. Run the App

```bash
flutter run
```

## 📦 Dependencies

### State Management
- `flutter_bloc` - BLoC pattern untuk state management
- `bloc` - Core BLoC library
- `equatable` - Value equality untuk objects

### Dependency Injection
- `get_it` - Service locator
- `injectable` - Code generation untuk DI

### Network
- `dio` - HTTP client

### Local Storage
- `shared_preferences` - Key-value storage

### Code Generation
- `json_annotation` & `json_serializable` - JSON serialization
- `freezed_annotation` & `freezed` - Immutable classes
- `build_runner` - Code generator

## 📁 Struktur Folder

```
lib/
├── core/                    # Shared utilities
│   ├── constants/          # App constants
│   ├── di/                 # Dependency injection
│   ├── errors/             # Error handling
│   ├── network/            # Network layer
│   └── utils/              # Utility classes
│
└── features/               # Feature modules
    └── example/            # Contoh feature
        ├── data/          # Data layer
        ├── domain/        # Domain layer
        └── presentation/ # Presentation layer
```

## 🎯 Cara Menambahkan Feature Baru

1. Buat folder baru di `lib/features/your_feature/`

2. **Domain Layer** (`domain/`):
   - Buat entity di `entities/`
   - Buat repository interface di `repositories/`
   - Buat use cases di `usecases/`

3. **Data Layer** (`data/`):
   - Buat model di `models/` (extends entity)
   - Buat data sources di `datasources/`
   - Buat repository implementation di `repositories/`

4. **Presentation Layer** (`presentation/`):
   - Buat BLoC (event, state, bloc) di `bloc/`
   - Buat pages di `pages/`
   - Buat widgets di `widgets/`

5. Register dependencies di `lib/core/di/injection_container.dart`

6. (Optional) Run build_runner untuk generate code

## 🔧 Configuration

### API Base URL

Edit `lib/core/constants/app_constants.dart` untuk mengubah base URL:

```dart
static const String baseUrl = 'https://api.example.com';
```

### Dependency Injection

Dependencies di-register di `lib/core/di/injection_container.dart`. Setelah menjalankan build_runner, injectable akan otomatis generate kode untuk class yang memiliki anotasi `@injectable`.

## 📝 Best Practices

1. **Separation of Concerns**: Setiap layer memiliki tanggung jawab yang jelas
2. **Dependency Inversion**: Domain layer tidak bergantung pada implementation details
3. **Testability**: Setiap layer dapat di-test secara independen
4. **Reusability**: Use cases dan entities dapat digunakan kembali

## 🧪 Testing

Setiap layer dapat di-test secara independen:

- **Domain**: Test use cases dengan mock repository
- **Data**: Test repository implementation dengan mock data sources
- **Presentation**: Test BLoC dengan mock use cases

## 📚 Resources

- [BLoC Documentation](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Documentation](https://docs.flutter.dev/)

## 📄 License

This project is open source and available under the MIT License.
