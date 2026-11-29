# 🛍️ Tele Store

A full-featured **e-commerce mobile app** built with **Flutter**, with a customer side (browse, search, cart, orders) and an admin side (dashboard, products, users, orders, push notifications).

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Firestore%20%7C%20FCM-FFCA28?logo=firebase&logoColor=black)
![State](https://img.shields.io/badge/State-Bloc%2FCubit-blueviolet)
![Backend](https://img.shields.io/badge/API-DummyJSON-green)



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