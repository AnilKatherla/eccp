
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../model/awc_model.dart';

class AwcViewModel extends ChangeNotifier {
  List<AwcModel> _awcs = [];
  List<AwcModel> get awcs => _awcs;

  String _searchQuery = "";
  String get searchQuery => _searchQuery;

  bool isLoading = false;
  String errorMessage = '';

  /// Fetch data from API
  Future<void> fetchAwcData() async {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    // ✅ Base API
    String apiUrl = 'https://ivadesigntech.com/anganwadi/api/Anganwadi/getAnganwadies';

    final url = Uri.parse(apiUrl);

    try {
      final response = await http.get(url).timeout(
        const Duration(seconds: 15),
        onTimeout: () => throw Exception('Request timed out'),
      );

      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['status'] == true && data['data'] != null) {
          _awcs = List<AwcModel>.from(
            data['data'].map((e) => AwcModel.fromJson(e)),
          );
        } else {
          errorMessage = data['message'] ?? 'Invalid data from server';
        }
      } else {
        errorMessage = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      if (kDebugMode) print('Error fetching AWC data: $e');
      errorMessage = 'Failed to fetch data. Please check your connection.';
    }

    isLoading = false;
    notifyListeners();
  }

  /// Update search query
  void updateSearch(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  /// Filter by sector + search
  List<AwcModel> filteredBySector(String sector) {
    return _awcs.where((awc) {
      final matchesSector = sector == "All" || awc.sectorName == sector;
      final matchesSearch = _searchQuery.isEmpty ||
          awc.awwName.toLowerCase().contains(_searchQuery) ||
          awc.awhName.toLowerCase().contains(_searchQuery) ||
          awc.awcName.toLowerCase().contains(_searchQuery) ||
          awc.divisionNo.toLowerCase().contains(_searchQuery) ||
          awc.awcAddress.toLowerCase().contains(_searchQuery);
      return matchesSector && matchesSearch;
    }).toList();
  }
}
