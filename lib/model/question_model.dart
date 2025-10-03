
class Question {
  final String question;
  final Map<String, String> options; // key: "A", "B", "C"; value: option text
  final bool isPerStudent; // true if the question needs per-student answers

  Question({
    required this.question,
    required this.options,
    this.isPerStudent = true, // default to per-student
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    final subOptions = List<String>.from(json['sub_options'] ?? []);
    final optionsMap = <String, String>{};

    // Convert list to map: "A": option1, "B": option2, ...
    for (int i = 0; i < subOptions.length; i++) {
      final key = String.fromCharCode(65 + i); // ASCII 65 = 'A'
      optionsMap[key] = subOptions[i];
    }

    return Question(
      question: json['question'] ?? '',
      options: optionsMap,
      isPerStudent: true, // You can adjust based on your logic
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'sub_options': options.values.toList(),
    };
  }
}
