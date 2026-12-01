/// State của một màn danh sách có phân trang, dùng cùng [IListMixin].
abstract interface class IListState<T> {
  List<T> get items;

  bool get hasReachedMax;
}
