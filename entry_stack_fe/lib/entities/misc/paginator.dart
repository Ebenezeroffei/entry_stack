class PaginatorEntity<T> {
  final int currentPage;
  final String? next;
  final String? previous;
  final List<T> results;

  PaginatorEntity({
    required this.currentPage,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory PaginatorEntity.fromJson(Map<String, dynamic> json, List<T> results) {
    final paginationInfo = json['pagination'] as Map<String, dynamic>;
    return PaginatorEntity(
      currentPage: paginationInfo['currentPage'],
      next: paginationInfo['next'],
      previous: paginationInfo['prev'],
      results: results,
    );
  }

  PaginatorEntity<T> updateResults(List<T> newResults) {
    return PaginatorEntity(
      currentPage: currentPage,
      next: next,
      previous: previous,
      results: [...results, ...newResults],
    );
  }
}
