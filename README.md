# Apa Yak - Latihan Responsi IF-C

Aplikasi toko online berbasis Flutter yang menampilkan produk dari API eksternal [dummyjson.com](https://dummyjson.com/products), dilengkapi fitur login, cart per-user, dan penyimpanan lokal menggunakan Hive & SharedPreferences.

---

## 📱 Fitur Aplikasi

| Fitur | Keterangan |
|---|---|
| Login | Username bebas, password = NIM |
| Persistent Login | Tidak perlu login ulang selama belum logout |
| Home | Daftar produk dari API + info username + tombol cart |
| Detail Produk | Info lengkap produk, qty selector, Add to Cart |
| Cart | List produk per-user, bisa hapus item, tampil total harga |
| Profile | Info username, deskripsi, tombol logout |
| Bottom Navigation | Home & Profile |

---

## 🗂️ Struktur Folder

```
toko_online/
├── lib/
│   ├── main.dart                  # Entry point, inisialisasi Hive & cek status login
│   │
│   ├── models/                    # Data model
│   │   ├── product_model.dart     # Model produk dari API dummyjson
│   │   ├── cart_item_model.dart   # Model item cart (Hive HiveObject)
│   │   └── cart_item_model.g.dart # Generated adapter untuk Hive
│   │
│   ├── services/                  # Layer service / akses data
│   │   ├── product_service.dart   # HTTP request ke dummyjson API
│   │   └── hive_service.dart      # CRUD operasi Hive (cart)
│   │
│   ├── controllers/               # GetX State Management
│   │   ├── auth_controller.dart   # Login, logout, cek session (SharedPreferences)
│   │   ├── product_controller.dart# Fetch & simpan list produk
│   │   ├── cart_controller.dart   # Kelola cart (add, remove, load per-user)
│   │   └── detail_controller.dart # Qty selector di halaman detail
│   │
│   ├── views/                     # UI / Halaman
│   │   ├── auth/
│   │   │   └── login_page.dart    # Halaman login
│   │   ├── home/
│   │   │   ├── main_page.dart     # Bottom navigation bar wrapper
│   │   │   └── home_page.dart     # Halaman home (list produk)
│   │   ├── detail/
│   │   │   └── detail_page.dart   # Halaman detail produk
│   │   ├── cart/
│   │   │   └── cart_page.dart     # Halaman keranjang belanja
│   │   └── profile/
│   │       └── profile_page.dart  # Halaman profile & logout
│   │
│   └── utils/                     # Helper & konfigurasi
│       ├── app_routes.dart        # Definisi named routes GetX
│       └── app_bindings.dart      # Dependency injection GetX (put controllers)
│
├── test/
│   └── widget_test.dart           # Basic widget test
│
└── pubspec.yaml                   # Dependencies project
```

---

## 📦 Library yang Digunakan

| Library | Versi | Kegunaan |
|---|---|---|
| `get` | ^4.6.6 | State management, routing, snackbar |
| `shared_preferences` | ^2.2.3 | Simpan session login (username, status login) |
| `hive` | ^2.2.3 | Local database untuk data cart |
| `hive_flutter` | ^1.1.0 | Inisialisasi Hive di Flutter |
| `http` | ^1.2.1 | HTTP request ke API dummyjson |

---

## 🔐 Cara Login

- **Username**: bebas (isi apa saja)
- **Password**: NIM `123230150`

---

## 🏗️ Arsitektur

Project ini menggunakan pola **MVC sederhana** yang dipadukan dengan **GetX**:

- **Model** → representasi data (`models/`)
- **View** → tampilan UI (`views/`)
- **Controller** → logika bisnis & state (`controllers/`)
- **Service** → akses data eksternal & lokal (`services/`)

Alur data:
```
View → Controller → Service → (API / Hive / SharedPreferences)
                ↑
           Reactive (Obx)
```

---

## 🚀 Cara Menjalankan

```bash
flutter pub get
flutter run
```
