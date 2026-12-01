enum CourseLanguage {
  english('Tiếng Anh', 'en-GB'),
  korean('Tiếng Hàn', 'ko-KR'),
  chinese('Tiếng Trung', 'zh-CN');

  const CourseLanguage(this.label, this.locale);
  final String label;
  final String locale;

  bool get isAvailable => this == korean;
}
