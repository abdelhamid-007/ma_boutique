# Ma Boutique

![CI](https://github.com/abdelhamid-007/ma_boutique/actions/workflows/ci.yml/badge.svg)

Examen TP Développement mobile, Semestre 01 · 2026/2027 (enseignant : Ahmed Ammar).

## Auteur

- **Nom :** NOM
- **Prénom :** Prénom
- **Groupe :** Groupe A

## Description

Application Flutter de boutique : connexion, accueil avec tiroir, liste des
produits téléchargée depuis l'API [DummyJSON](https://dummyjson.com/products?limit=20),
détail d'un produit avec quantité et total, page « À propos ». La connexion est
mémorisée avec `shared_preferences`.

## Fonctionnalités

| Partie | Contenu | Fichier(s) |
|---|---|---|
| E1 | Écran de connexion | `lib/login_page.dart` |
| E2 | Accueil et tiroir | `lib/home_page.dart`, `lib/my_drawer.dart` |
| E3 | Page À propos | `lib/apropos_page.dart` |
| E4 | Liste des produits (API) | `lib/api.dart`, `lib/produits_page.dart` |
| E5 | Détail, quantité et total | `lib/produit_page.dart` |
| E6 | Connexion mémorisée | `lib/main.dart` (+ connexion et déconnexion) |
| E7 | GitHub et README | `README.md` |

## Lancer le projet

```bash
flutter pub get
flutter run -d chrome
```

## Tests et intégration continue

```bash
dart format .
flutter analyze
flutter test
```

Chaque `push` lance le workflow GitHub Actions (`.github/workflows/ci.yml`) :
formatage, analyse, tests, puis build web.
