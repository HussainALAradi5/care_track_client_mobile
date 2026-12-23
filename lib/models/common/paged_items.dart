/// Items loaded so far from a paged list, and whether more pages exist.
class PagedItems<T> {
  const PagedItems({required this.items, required this.nextPage, required this.hasNext, this.loadingMore = false})
    : isLoaded = true;

  /// Stands in for the rows of another Hospital until this one's arrive: neither those rows nor "nothing here" is true.
  const PagedItems.notLoaded() : items = const [], nextPage = 0, hasNext = false, loadingMore = false, isLoaded = false;

  final List<T> items;
  final int nextPage;
  final bool hasNext;
  final bool loadingMore;
  final bool isLoaded;

  PagedItems<T> copyWith({List<T>? items, int? nextPage, bool? hasNext, bool? loadingMore}) => PagedItems(
    items: items ?? this.items,
    nextPage: nextPage ?? this.nextPage,
    hasNext: hasNext ?? this.hasNext,
    loadingMore: loadingMore ?? this.loadingMore,
  );
}
