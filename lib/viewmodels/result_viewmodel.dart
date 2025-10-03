
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../model/result_model.dart';

class ResultViewModel extends ChangeNotifier {
  List<ResultModel> _results = [];
  List<ResultModel> get results => _results;

  bool isLoading = false;
  String errorMessage = '';

  /// Fetch results from API
  Future<void> fetchResults(String apiUrl) async {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    try {
      final url = Uri.parse(apiUrl); // ✅ Direct API URL
      final response = await http.get(url).timeout(
        const Duration(seconds: 15),
        onTimeout: () => throw Exception("Request timed out"),
      );

      if (kDebugMode) {
        print("Results API Response Status: ${response.statusCode}");
        print("Results API Response Body: ${response.body}");
      }

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == true && data['data'] != null) {
          final List<dynamic> jsonData = data['data'];
          _results = jsonData.map((e) => ResultModel.fromJson(e)).toList();
        } else {
          errorMessage = data['message'] ?? "Invalid data format";
        }
      } else {
        errorMessage = "Server error: ${response.statusCode}";
      }
    } catch (e) {
      if (kDebugMode) print("Error fetching results: $e");
      errorMessage = "Failed to fetch results. Please check your connection.";
    }

    isLoading = false;
    notifyListeners();
  }
}
