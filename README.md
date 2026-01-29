# LAB 5 - Building A Movie Detail App With Navigation

## Mục tiêu

Xây dựng ứng dụng Flutter đơn giản để thực hành:
- Navigation giữa các màn hình
- Truyền đối tượng (objects) giữa các routes
- Xây dựng UI với scrollable layout

## Cấu trúc Project

```
lib/
 ├── main.dart              # Entry point, MaterialApp setup
 ├── models/
 │    └── movie.dart        # Movie data model
 ├── data/
 │    └── sample_data.dart  # Static movie data
 ├── screens/
 │    ├── home_screen.dart  # Movie list screen
 │    └── movie_detail_screen.dart # Detail screen
 └── widgets/
      ├── movie_card.dart   # Movie list item widget
      ├── hero_banner.dart  # Hero image with gradient
      └── trailer_list.dart # Trailer list widget
```

## Tính năng

### Home Screen
- Hiển thị danh sách phim với ListView.builder
- Mỗi item hiển thị: poster, title, rating, genres
- Thanh tìm kiếm để filter phim (tính năng nâng cao)
- Tap vào phim để navigate đến Detail Screen

### Movie Detail Screen
- Hero banner với poster và gradient overlay
- Genre chips
- Movie overview
- Action buttons: Favorite, Rate, Share
- Danh sách trailers
- Favorite toggle với setState() (tính năng nâng cao)

## Cách chạy

### Android Studio / VS Code

1. Mở terminal trong thư mục project
2. Chạy lệnh:
```bash
flutter pub get
flutter run
```

### DartPad

1. Copy toàn bộ code vào một file
2. Truy cập https://dartpad.dev/
3. Chọn "New Pad" > "Flutter"
4. Paste code và nhấn "Run"

## Navigation

App sử dụng `Navigator.push` với `MaterialPageRoute`:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => MovieDetailScreen(movie: movie),
  ),
);
```

Movie object được truyền qua constructor của MovieDetailScreen.

## Hero Animation

Hero animation được sử dụng để tạo hiệu ứng chuyển đổi mượt mà cho poster:

```dart
Hero(
  tag: 'movie-poster-${movie.id}',
  child: Image.network(movie.posterUrl),
)
```

Tag phải giống nhau ở cả HomeScreen và DetailScreen.

## Yêu cầu hệ thống

- Flutter SDK >= 3.5.0
- Dart SDK >= 3.5.0

## Tác giả

PRM392 - Mobile Programming
