import 'package:equatable/equatable.dart';

class DataObject<T> extends Equatable {
  late final bool loading;
  late final bool initialFetchComplete;
  late final T data;

  DataObject<T> copyWith({bool? loading, bool? initialFetchComplete, T? data}) => DataObject<T>(
        data ?? this.data,
        loading: loading ?? this.loading,
        initialFetchComplete: initialFetchComplete ?? this.initialFetchComplete,
      );

  DataObject(this.data, {this.loading = true, this.initialFetchComplete = false});

  @override
  List<Object?> get props => [loading, initialFetchComplete, data];
}

class DataList<T> extends Equatable {
  late final bool loading;
  late final bool initialFetchComplete;
  late final List<T> data;

  DataList<T> copyWith({bool? loading, bool? initialFetchComplete, List<T>? data}) => DataList<T>(
        data ?? this.data,
        loading: loading ?? this.loading,
        initialFetchComplete: initialFetchComplete ?? this.initialFetchComplete,
      );

  DataList(this.data, {this.loading = true, this.initialFetchComplete = false});

  @override
  List<Object?> get props => [loading, initialFetchComplete, data];
}

class PaginatedResponse<T> extends Equatable {
  final List<T> items;
  final int totalItems;
  final int itemsPerPage;
  final int totalPages;
  final int currentPage;

  const PaginatedResponse({
    required this.items,
    this.totalItems = 0,
    this.itemsPerPage = 0,
    this.totalPages = 0,
    this.currentPage = 0,
  });

  factory PaginatedResponse.fromJson(Map<String, dynamic> json, T Function(Map<String, dynamic>) fromJson) {
    final meta = json['meta'];
    return PaginatedResponse(
      items:
          json['items'] is List ? json['items'].map((item) => fromJson(item)).cast<T>().toList() : [],
      totalItems: meta?['totalItems'] ?? 0,
      itemsPerPage: meta?['itemsPerPage'] ?? 0,
      totalPages: meta?['totalPages'] ?? 0,
      currentPage: meta?['currentPage'] ?? 0,
    );
  }

  @override
  List<Object?> get props => [items, totalItems, itemsPerPage, totalPages, currentPage];
}
