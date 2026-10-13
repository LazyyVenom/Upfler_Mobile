class Page<T> {
  const Page({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    required this.pages,
  });

  factory Page.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) itemFromJson,
  ) {
    return Page(
      items: [
        for (final item in json['items'] as List<dynamic>)
          itemFromJson(item as Map<String, dynamic>),
      ],
      total: json['total'] as int,
      page: json['page'] as int,
      size: json['size'] as int,
      pages: json['pages'] as int,
    );
  }

  final List<T> items;
  final int total;
  final int page;
  final int size;
  final int pages;
}
