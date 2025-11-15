# Clean Architecture dengan BLoC

Struktur folder ini mengikuti prinsip Clean Architecture dengan menggunakan BLoC pattern untuk state management.

## Struktur Folder

```
lib/
├── core/                          # Shared utilities dan core functionality
│   ├── constants/                 # App constants
│   │   └── app_constants.dart
│   ├── di/                        # Dependency Injection
│   │   ├── injection_container.dart
│   │   └── injection_container.config.dart (generated)
│   ├── errors/                    # Error handling
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── network/                   # Network layer
│   │   └── api_client.dart
│   └── utils/                     # Utility classes
│       └── result.dart
│
└── features/                      # Feature modules
    └── example/                   # Contoh feature
        ├── data/                  # Data Layer
        │   ├── datasources/       # Data sources (remote & local)
        │   │   ├── example_remote_data_source.dart
        │   │   └── example_local_data_source.dart
        │   ├── models/            # Data models (extends entities)
        │   │   ├── example_model.dart
        │   │   └── example_model.g.dart (generated)
        │   └── repositories/      # Repository implementations
        │       └── example_repository_impl.dart
        │
        ├── domain/                # Domain Layer (Business Logic)
        │   ├── entities/          # Business entities (pure Dart objects)
        │   │   └── example_entity.dart
        │   ├── repositories/      # Repository interfaces
        │   │   └── example_repository.dart
        │   └── usecases/          # Use cases (business logic)
        │       ├── get_examples_usecase.dart
        │       ├── get_example_by_id_usecase.dart
        │       ├── create_example_usecase.dart
        │       ├── update_example_usecase.dart
        │       └── delete_example_usecase.dart
        │
        └── presentation/         # Presentation Layer (UI)
            ├── bloc/              # BLoC files
            │   ├── example_bloc.dart
            │   ├── example_event.dart
            │   ├── example_state.dart
            │   └── example_bloc_provider.dart
            ├── pages/             # Pages/Screens
            │   └── example_page.dart
            └── widgets/           # Reusable widgets
                ├── example_list_widget.dart
                ├── example_loading_widget.dart
                └── example_error_widget.dart
```

## Layer Architecture

### 1. Domain Layer (Business Logic)
- **Entities**: Pure Dart objects yang merepresentasikan business objects
- **Repositories**: Interface/contract untuk data access
- **Use Cases**: Business logic yang spesifik untuk setiap operasi

**Dependency**: Tidak bergantung pada layer lain (pure Dart)

### 2. Data Layer (Data Management)
- **Models**: Data models yang extends entities, dengan JSON serialization
- **Data Sources**: 
  - Remote: API calls
  - Local: Cache/local storage
- **Repository Implementation**: Implementasi dari repository interface

**Dependency**: Bergantung pada Domain layer

### 3. Presentation Layer (UI)
- **BLoC**: State management (Events, States, BLoC class)
- **Pages**: UI screens
- **Widgets**: Reusable UI components

**Dependency**: Bergantung pada Domain layer

## Dependency Flow

```
Presentation → Domain ← Data
```

- Presentation layer hanya bergantung pada Domain layer
- Data layer mengimplementasikan interface dari Domain layer
- Domain layer tidak bergantung pada layer lain

## Cara Menggunakan

### 1. Setup Dependencies

```bash
flutter pub get
```

### 2. Generate Code

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Ini akan generate:
- `example_model.g.dart` untuk JSON serialization
- `injection_container.config.dart` untuk dependency injection

### 3. Menambahkan Feature Baru

1. **Buat folder feature** di `lib/features/your_feature/`

2. **Domain Layer**:
   - Buat entity di `domain/entities/`
   - Buat repository interface di `domain/repositories/`
   - Buat use cases di `domain/usecases/`

3. **Data Layer**:
   - Buat model di `data/models/` (extends entity)
   - Buat data sources di `data/datasources/`
   - Buat repository implementation di `data/repositories/`

4. **Presentation Layer**:
   - Buat BLoC (event, state, bloc) di `presentation/bloc/`
   - Buat pages di `presentation/pages/`
   - Buat widgets di `presentation/widgets/`

5. **Tambahkan @injectable** pada:
   - Use cases
   - Data sources
   - Repository implementations

6. **Generate code** lagi setelah menambahkan @injectable

## Dependency Injection

Menggunakan `injectable` dan `get_it` untuk dependency injection.

Semua class yang di-inject harus memiliki anotasi:
- `@injectable` untuk singleton
- `@LazySingleton()` untuk lazy singleton
- `@factory` untuk factory

## BLoC Pattern

### Event
Event merepresentasikan user actions atau triggers dari UI.

### State
State merepresentasikan kondisi UI pada suatu waktu.

### BLoC
BLoC menghubungkan Events dengan States, menggunakan Use Cases untuk business logic.

## Best Practices

1. **Separation of Concerns**: Setiap layer memiliki tanggung jawab yang jelas
2. **Dependency Inversion**: Domain layer tidak bergantung pada implementation details
3. **Testability**: Setiap layer dapat di-test secara independen
4. **Reusability**: Use cases dan entities dapat digunakan kembali
5. **Maintainability**: Struktur yang jelas memudahkan maintenance

## Error Handling

- **Exceptions**: Digunakan di Data layer (ServerException, CacheException, dll)
- **Failures**: Digunakan di Domain layer (ServerFailure, CacheFailure, dll)
- **Result**: Wrapper untuk success/error di Use Cases

## Testing

Setiap layer dapat di-test secara independen:
- **Domain**: Test use cases dengan mock repository
- **Data**: Test repository implementation dengan mock data sources
- **Presentation**: Test BLoC dengan mock use cases

