import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class SearchFilterController extends GetxController {
  /// RAW DATA
  RxList<Map<String, dynamic>> allItems = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> allDeals = <Map<String, dynamic>>[].obs;

  /// FILTERED RESULT
  RxList<Map<String, dynamic>> filteredItems = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> filteredDeals = <Map<String, dynamic>>[].obs;

  /// FILTER STATES
  RxString searchText = ''.obs;
  RxString category = ''.obs;
  RxDouble minPrice = 0.0.obs;
  RxDouble maxPrice = 10000.0.obs;
  RxString sortOrder = ''.obs; // low_high / high_low

  /// INIT
  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  /// FETCH DATA
  Future<void> fetchData() async {
    final itemsSnap =
        await FirebaseFirestore.instance.collection('items').get();
    final dealsSnap =
        await FirebaseFirestore.instance.collection('deals').get();

    allItems.value =
        itemsSnap.docs.map((e) => e.data()).toList();
    allDeals.value =
        dealsSnap.docs.map((e) => e.data()).toList();

    applyFilters();
  }

  /// APPLY FILTERS
  void applyFilters() {
    filteredItems.value = allItems.where((item) {
      final price = (item['price'] ?? 0).toDouble();
      final name = (item['name'] ?? '').toString().toLowerCase();

      if (searchText.isNotEmpty &&
          !name.contains(searchText.value.toLowerCase())) {
        return false;
      }

      if (category.isNotEmpty &&
          !(item['category'] ?? '')
              .toString()
              .toLowerCase()
              .contains(category.value.toLowerCase())) {
        return false;
      }

      if (price < minPrice.value || price > maxPrice.value) {
        return false;
      }

      return true;
    }).toList();

    filteredDeals.value = allDeals.where((deal) {
      final price = (deal['price'] ?? 0).toDouble();
      final name = (deal['name'] ?? '').toString().toLowerCase();

      if (searchText.isNotEmpty &&
          !name.contains(searchText.value.toLowerCase())) {
        return false;
      }

      if (price < minPrice.value || price > maxPrice.value) {
        return false;
      }

      return true;
    }).toList();

    /// SORT
    if (sortOrder.value == 'low_high') {
      filteredItems.sort(
          (a, b) => (a['price']).compareTo(b['price']));
      filteredDeals.sort(
          (a, b) => (a['price']).compareTo(b['price']));
    }

    if (sortOrder.value == 'high_low') {
      filteredItems.sort(
          (a, b) => (b['price']).compareTo(a['price']));
      filteredDeals.sort(
          (a, b) => (b['price']).compareTo(a['price']));
    }
  }

  /// RESET
  void clearFilters() {
    searchText.value = '';
    category.value = '';
    minPrice.value = 0;
    maxPrice.value = 10000;
    sortOrder.value = '';
    applyFilters();
  }
}