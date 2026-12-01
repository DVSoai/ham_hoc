# Ham Học

Base Flutter cho Android và Web. Ham Học dành cho người Việt mới bắt đầu học tiếng Anh, Hàn và Trung theo cấp L0–L3. Giao diện mặc định dùng tiếng Việt.
Giao diện dùng Noto Sans với Noto Sans KR và SC. Roboto được đóng gói để Flutter Web có sẵn font dự phòng của bộ render.

## Chạy và kiểm tra

Dự án dùng Flutter 3.44.2 và yêu cầu Dart tương thích `^3.12.2`. Để chạy trên Android, cài Android SDK và kết nối thiết bị hoặc bật máy ảo. Để chạy Web, cài Chrome hoặc dùng thiết bị `web-server`.

```sh
flutter pub get
dart run build_runner build
flutter analyze
flutter run -d chrome
```

Dùng `flutter devices` để lấy ID của thiết bị Android và chạy `flutter run -d <device-id>`. Dùng `flutter build web` hoặc `flutter build apk` để tạo bản build. Mở app tại `/` để kiểm tra logo sách, tên Ham Học và dòng “Base đã sẵn sàng”.

## Cấu hình Supabase

Base khởi động được khi chưa cấu hình Supabase. Khi có dự án Supabase, sao chép file mẫu và thay hai giá trị bằng Project URL và publishable key.

```sh
cp config/supabase.example.json config/supabase.local.json
flutter run -d chrome --dart-define-from-file=config/supabase.local.json
```

Tham số `--dart-define-from-file` cũng dùng được với lệnh build. Có thể truyền từng giá trị qua `--dart-define` với hai tên `SUPABASE_URL` và `SUPABASE_PUBLISHABLE_KEY`. File local được Git bỏ qua. Publishable key có thể xuất hiện trong bản build phía client. Giữ service-role key và secret key ở phía máy chủ. Khi URL hoặc key bị bỏ trống hoặc dùng giá trị mẫu, bootstrap bỏ qua khởi tạo Supabase.

## Cấu trúc

```text
lib/
  main.dart, app.dart
  core/
    base/, config/, constants/, di/, error/, event_bus/, extensions/
    init/, localization/, network/, router/, theme/, utils/
  features/<feature>/
    data/{datasources,models,repositories}/
    domain/{entities,repositories,usecases}/
    presentation/{bloc,pages,widgets}/
  shared/{models,services}/
  common/{enums,mixin,widgets}/
assets/{translations,images,fonts}/
config/supabase.example.json
android/
web/
```

- `presentation` chứa UI và Bloc. Bloc gọi use case, còn widget hiển thị và gửi sự kiện.
- `domain` chứa entity, repository interface và use case bằng Dart thuần.
- `data` chứa model, repository implementation và datasource. Datasource gọi Supabase hoặc API. Bootstrap trong `core/init` khởi tạo Supabase SDK trước khi chạy app.
- DI dùng GetIt và Injectable. Routing dùng AutoRoute. Chạy lại `build_runner` khi sửa khai báo DI hoặc route.

Các route base gồm `/`, `/onboarding`, `/placement`, `/daily-goal`, `/vocabulary`, `/grammar`, `/lesson-player`, `/lesson-result`, `/hangul`, `/pinyin`, `/writing`, `/story`, `/flashcard`, `/wordbook` và `/profile`. Các màn phụ dùng chung template placeholder. Trên Web, dùng URL dạng `/#/placement` để mở trực tiếp route phụ.
