abstract interface class LearningPreviewSource<T> {
  Future<T> fetch();
}

abstract class SampleLearningPreviewSource<T>
    implements LearningPreviewSource<T> {
  const SampleLearningPreviewSource(this._content);

  final T _content;

  @override
  Future<T> fetch() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _content;
  }
}
