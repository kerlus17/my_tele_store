# 🛍️ Tele Store

A full-featured **e-commerce mobile app** built with **Flutter**, with a customer side (browse, search, cart, orders) and an admin side (dashboard, products, users, orders, push notifications).

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Firestore%20%7C%20FCM-FFCA28?logo=firebase&logoColor=black)
![State](https://img.shields.io/badge/State-Bloc%2FCubit-blueviolet)
![Backend](https://img.shields.io/badge/API-DummyJSON-green)

---

## 📸 Screenshots

> Add your screenshots to `docs/screenshots/` and update the paths below.

| Home | Product details | Cart | Admin dashboard |
|:---:|:---:|:---:|:---:|
| ![Home](docs/screenshots/home.png) | ![Details](docs/screenshots/details.png) | ![Cart](docs/screenshots/cart.png) | ![Dashboard](docs/screenshots/dashboard.png) |

---

## ✨ Features

### 👤 Customer
- Sign in / create account
- Home with banners, categories and products
- Browse products by category
- Search by name with a price-range filter
- Product details with reviews and sharing
- Cart and favourites
- Place orders (cash / InstaPay)
- Order history
- Push notifications (Firebase Cloud Messaging + local notifications)
- Profile, **dark mode** and **Arabic / English** localization
- Deep links

### 🛠️ Admin
- Dashboard with totals (products, categories, users)
- Manage products (create, update, delete)
- Manage categories
- Manage users
- Manage orders
- Send push notifications to customers

---

## 🧰 Tech Stack

| Area | Tools |
|---|---|
| Framework | Flutter / Dart |
| State management | `flutter_bloc`, `bloc_concurrency` |
| Networking | `dio`, `pretty_dio_logger` |
| Code generation | `freezed`, `json_serializable`, `hive_ce` adapters |
| Local storage | `hive_ce`, `shared_preferences` |
| Dependency injection | `get_it` |
| Firebase | `cloud_firestore`, `firebase_messaging`, `firebase_core` |
| Notifications | `flutter_local_notifications` |
| UI | `flutter_screenutil`, `cached_network_image`, `shimmer`, `carousel_slider`, `flutter_animate`, `flutter_svg` |
| Config | `flutter_dotenv` (`.env.dev` / `.env.prod`) |
| Misc | `app_links`, `share_plus`, `image_picker`, `connectivity_plus`, `permission_handler` |

---

## 🏗️ Architecture

The project follows a **feature-first** structure. Each feature is split into layers:

```
UI (screens/widgets)
      ↓ events
   Bloc / Cubit
      ↓
   Repository   → returns ApiResult (success / failure, via freezed)
      ↓
   Data source
      ↓
ApiService (Dio)  /  Firestore  /  Hive
```

```
lib/
├── core/
│   ├── app/            # app cubit, env variables, connectivity, image upload
│   ├── common/         # shared widgets, dialogs, toasts, loading, animations
│   ├── di/             # get_it setup
│   ├── enums/
│   ├── routes/
│   ├── serves/
│   │   ├── graphql/    # ApiService (DummyJSON REST) + DioFactory *
│   │   ├── hive/
│   │   ├── push_notifications/
│   │   └── shared_pref/
│   ├── style/          # colors, fonts, images, theme
│   └── utils/
├── features/
│   ├── auth/
│   ├── admin/          # dashBoard, add_product, add_categories, users,
│   │                   # orders_admin, add_notification, home_admin
│   └── customer/       # home, category, search, product_details, cart,
│                       # favourite, order, notifications, profile, main
├── language/           # localization (ar / en)
├── firebase_options.dart
├── main.dart
└── tele_store.dart
```

\* The folder is still named `graphql` for historical reasons (the app used a GraphQL backend before). It now contains REST code.

---

## 🌐 Backend

The app uses the free mock API **[DummyJSON](https://dummyjson.com)**.

`ApiService` calls DummyJSON, and `DummyJsonMapper` converts its responses into the JSON shape the app's models already expect. This keeps the models, blocs and UI independent from the API format.

### Test accounts

DummyJSON users log in with a **username** (or the email, which the app resolves to a username).

| Role | Username | Email | Password |
|---|---|---|---|
| Admin | `emilys` | `emily.johnson@x.dummyjson.com` | `emilyspass` |

More users: <https://dummyjson.com/users>. Any user whose role is not `admin` is treated as a customer.

### ⚠️ DummyJSON limitations

DummyJSON is a **mock** backend, so:

- Create / update / delete requests (products, users) are **simulated and not persisted**.
- Sign up returns success but the new user **cannot log in** afterwards.
- There are **no category write endpoints**, so adding, editing or deleting categories is unsupported.
- There is **no image upload endpoint**. `ApiService.uploadImage` returns a placeholder image URL. Replace it with Firebase Storage or Cloudinary for real uploads.
- Price filtering is done on the client side.

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (stable channel) and Dart
- A Firebase project (Firestore + Cloud Messaging)
- Android Studio or VS Code

### 1. Clone

```bash
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Environment files

Create `.env.dev` (and `.env.prod`) in the project root and register them under `assets:` in `pubspec.yaml`:

```env
ENV_TYPE=dev
notification_base_url=<your notification endpoint>
```

> These files are git-ignored. Never commit them.

### 4. Firebase

1. Create a Firebase project and enable **Cloud Firestore** and **Cloud Messaging**.
2. Run `flutterfire configure` to generate your own `lib/firebase_options.dart`.
3. Add `google-services.json` (Android) / `GoogleService-Info.plist` (iOS).

### 5. Generate code

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 6. Run

```bash
flutter run
```

---

## 🔐 Security notes

- Do **not** commit `.env.*`, `google-services.json`, service-account keys or any private key.
- Push notifications should be sent from a **server** (for example a Cloud Function), not from the app, because anything inside the app binary can be extracted.

---

## 🗺️ Roadmap

- [ ] Real backend or Firebase for auth, products and image upload
- [ ] Refresh-token flow
- [ ] Fix pagination on the "view all" screen
- [ ] Unit tests for repositories, blocs and the mapper
- [ ] Domain entities separated from API models
- [ ] Secure token storage (`flutter_secure_storage`)
- [ ] CI with GitHub Actions (`flutter analyze` + `flutter test`)

---

## 🤝 Contributing

1. Fork the repo
2. Create a branch: `git checkout -b feature/my-feature`
3. Commit: `git commit -m "feat: add my feature"`
4. Push and open a Pull Request

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for details.

---

## 👨‍💻 Author

**<Your Name>**
- GitHub: [@your-username](https://github.com/your-username)
- LinkedIn: <your-linkedin-url>
