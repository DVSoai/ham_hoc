enum SettingsItemId {
  account,
  changePhone,
  signOut,
  deleteData,
  notifications,
  sound,
  offline,
  language,
  support,
  about,
}

final class SettingsContent {
  const SettingsContent({required this.items});
  final List<SettingsItem> items;
}

final class SettingsItem {
  const SettingsItem({
    required this.id,
    required this.label,
    required this.subtitle,
  });
  final SettingsItemId id;
  final String label;
  final String subtitle;
}
