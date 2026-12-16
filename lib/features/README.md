# Features

Each feature module placed in this directory should follow Clean Architecture layers:

```text
features/<feature_name>/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── controllers/   # or bloc / cubit / providers
    ├── pages/
    └── widgets/
```
