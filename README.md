# Convertisseur de devises

Application Flutter de conversion de devises, avec des taux de change récupérés via une API REST et un historique des conversions.

## Fonctionnalités

- Conversion entre devises
- Consultation des taux de change
- Historique des conversions, stocké localement avec Drift (SQLite)

## Technologies

- [Flutter](https://flutter.dev) et Dart
- [Drift](https://drift.simonbinder.eu) pour la base de données locale
- API REST [Frankfurter](https://frankfurter.dev) pour les taux de change (gratuite, sans clé)

## Dépendances

| Paquet | Rôle |
|---|---|
| `http` | Appels à l'API Frankfurter |
| `drift`, `drift_flutter` | Base de données locale (SQLite) |
| `path_provider`, `path` | Gestion des chemins de fichiers |
| `intl` | Formatage des dates et des nombres |
| `date_field` | Champs de saisie de date |
| `country_flags` | Affichage des drapeaux |
| `material_ui`, `cupertino_icons` | Composants Material et icônes iOS |

Développement : `drift_dev` et `build_runner` (génération de code), `flutter_test` (tests).

Les versions sont indiquées dans [`pubspec.yaml`](pubspec.yaml). `flutter pub get` installe l'ensemble.

## Installation

Prérequis : le [SDK Flutter](https://docs.flutter.dev/get-started/install).

```bash
git clone https://github.com/Theo2M/flutter-currency-converter.git
cd flutter-currency-converter
flutter pub get
dart run build_runner build
flutter run
```

La commande `build_runner` régénère le code de la base de données (`database.g.dart`).

## Structure du code

```
lib/
├── main.dart              # Point d'entrée
├── database/
│   ├── connection/        # Connexion selon la plateforme (native ou web)
│   ├── database.dart      # Base de données Drift
│   └── tables.dart        # Définition des tables
└── pages/
    ├── converter.dart     # Conversion
    ├── exchange_rate.dart # Taux de change
    └── history.dart       # Historique
```

## Contexte

Projet personnel réalisé en 2025-2026 pour découvrir Dart et Flutter.