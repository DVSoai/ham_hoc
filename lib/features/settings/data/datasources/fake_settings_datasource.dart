import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/settings_content.dart';

class FakeSettingsDatasource
    extends SampleLearningPreviewSource<SettingsContent> {
  const FakeSettingsDatasource()
    : super(
        const SettingsContent(
          items: [
            SettingsItem(
              id: SettingsItemId.account,
              label: 'Tài khoản',
              subtitle: 'Quản lý thông tin cá nhân',
            ),
            SettingsItem(
              id: SettingsItemId.notifications,
              label: 'Thông báo',
              subtitle: 'Nhắc học, lộ trình, thành tích',
            ),
            SettingsItem(
              id: SettingsItemId.sound,
              label: 'Âm thanh',
              subtitle: 'Hiệu ứng và phát âm',
            ),
            SettingsItem(
              id: SettingsItemId.offline,
              label: 'Tải nội dung ngoại tuyến',
              subtitle: 'Học khi không có internet',
            ),
            SettingsItem(
              id: SettingsItemId.language,
              label: 'Ngôn ngữ ứng dụng',
              subtitle: 'Tiếng Việt',
            ),
            SettingsItem(
              id: SettingsItemId.support,
              label: 'Trợ giúp & Hỗ trợ',
              subtitle: 'Câu hỏi thường gặp, liên hệ',
            ),
            SettingsItem(
              id: SettingsItemId.changePhone,
              label: 'Đổi điện thoại?',
              subtitle: 'Giữ tiến độ khi chuyển sang máy mới',
            ),
            SettingsItem(
              id: SettingsItemId.signOut,
              label: 'Đăng xuất',
              subtitle: 'Thoát khỏi phiên hiện tại',
            ),
            SettingsItem(
              id: SettingsItemId.deleteData,
              label: 'Xóa dữ liệu',
              subtitle: 'Xóa dữ liệu tài khoản mẫu',
            ),
            SettingsItem(
              id: SettingsItemId.about,
              label: 'Về ứng dụng',
              subtitle: 'Phiên bản 1.0.0',
            ),
          ],
        ),
      );
}
