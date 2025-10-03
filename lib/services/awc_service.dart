// import 'dart:convert';
// import 'package:eccp/model/awc_model.dart';
// import 'package:http/http.dart' as http;


// class AwcService {
//   final String baseUrl = "https://example.com/api"; 

//   // Fetch list of AWCs
//   Future<List<AwcModel>> getAwcList() async {
//     final response = await http.get(Uri.parse('$baseUrl/awc/list')); 

//     if (response.statusCode == 200) {
//       final List<dynamic> jsonList = json.decode(response.body);
//       return jsonList.map((json) => AwcModel.fromJson(json)).toList();
//     } else {
//       throw Exception("Failed to fetch AWC list");
//     }
//   }
// }
