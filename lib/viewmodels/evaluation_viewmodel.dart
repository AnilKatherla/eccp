// lib/viewmodels/evaluation_viewmodel.dart
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../model/question_model.dart';

class EvaluationViewModel extends ChangeNotifier {
  // List of all questions
  List<Question> _questions = [];
  List<Question> get questions => _questions;

  // Total number of children
  int childrenCount = 3;

  // Per-question student counter
  Map<int, int> perQuestionStudentCount = {};

  // Per-student answers
  Map<int, Map<int, List<String>>> answersPerStudent = {};

  // General answers
  Map<int, List<String>> answersGeneral = {};

  // Expanded state
  Set<int> expandedQuestions = {};

  // Student gender per question
  Map<int, Map<int, String>> studentGenders = {};

  /// ✅ Load questions directly from API (no CORS hack)
  Future<void> loadQuestionsFromApi(String apiUrl) async {
    try {
      final url = Uri.parse(apiUrl);
      final response = await http.get(url).timeout(
        const Duration(seconds: 15),
        onTimeout: () => throw Exception("Request timed out"),
      );

      if (kDebugMode) {
        print("Response status: ${response.statusCode}");
        print("Response body: ${response.body}");
      }

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == true && data['data'] != null) {
          final List<dynamic> jsonData = data['data'];
          _questions = jsonData.map((e) => Question.fromJson(e)).toList();

          // Initialize counters
          for (int i = 0; i < _questions.length; i++) {
            perQuestionStudentCount[i] = 0;
          }

          notifyListeners();
        } else {
          throw Exception("Invalid response format from API");
        }
      } else {
        throw Exception("Failed to load questions: ${response.statusCode}");
      }
    } catch (e) {
      if (kDebugMode) print("Error loading questions: $e");
      rethrow;
    }
  }

  // Expand/collapse
  void toggleExpand(int index) {
    if (expandedQuestions.contains(index)) {
      expandedQuestions.remove(index);
    } else {
      expandedQuestions.add(index);
    }
    notifyListeners();
  }

  // Set student gender
  void setStudentGender(int studentIndex, int questionIndex, String gender) {
    studentGenders.putIfAbsent(studentIndex, () => {});
    studentGenders[studentIndex]![questionIndex] = gender;
    notifyListeners();
  }

  // Toggle student answer
  void toggleStudentAnswer(int student, int question, String option) {
    answersPerStudent.putIfAbsent(student, () => {});

    if (answersPerStudent[student]?[question]?.contains(option) ?? false) {
      answersPerStudent[student]![question] = [];
    } else {
      answersPerStudent[student]![question] = [option];
    }

    notifyListeners();
  }

  // Toggle general answer
  void toggleGeneralAnswer(int question, String option) {
    answersGeneral.putIfAbsent(question, () => []);

    if (answersGeneral[question]!.contains(option)) {
      answersGeneral[question] = [];
    } else {
      answersGeneral[question] = [option];
    }

    notifyListeners();
  }

  // Increase/decrease children
  void increaseChildren() {
    childrenCount++;
    _adjustPerQuestionCounts();
    notifyListeners();
  }

  void decreaseChildren() {
    if (childrenCount > 1) {
      childrenCount--;
      _adjustPerQuestionCounts();
      notifyListeners();
    }
  }

  // Increase/decrease per-question student counter
  void increaseQuestionStudent(int questionIndex) {
    final current = perQuestionStudentCount[questionIndex] ?? 0;
    if (current < childrenCount) {
      perQuestionStudentCount[questionIndex] = current + 1;
      notifyListeners();
    }
  }

  void decreaseQuestionStudent(int questionIndex) {
    final current = perQuestionStudentCount[questionIndex] ?? 0;
    if (current > 0) {
      perQuestionStudentCount[questionIndex] = current - 1;
      notifyListeners();
    }
  }

  // Adjust counters when childrenCount changes
  void _adjustPerQuestionCounts() {
    perQuestionStudentCount.forEach((key, value) {
      if (value > childrenCount) {
        perQuestionStudentCount[key] = childrenCount;
      }
    });
  }
}
