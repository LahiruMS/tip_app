import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tipapp/types/server_data.dart';

extension PagingControllerExt on PagingController {
  void processRequest(Future<PaginatedResponse<dynamic>> Function(int, int) request, int? page, {int pageSize = 10}) async {
    page ??= firstPageKey ?? 1;
    if (page == firstPageKey && itemList != null && itemList!.isNotEmpty) {
      clear();
    }
    final response = await request(page!, pageSize);
    if (response.items.length < pageSize) {
      appendLastPage(response.items);
    } else {
      final nextPageKey = page + 1;
      appendPage(response.items, nextPageKey);
    }
  }
  void clear() {
    itemList = null;
    nextPageKey = firstPageKey;
  }
}
