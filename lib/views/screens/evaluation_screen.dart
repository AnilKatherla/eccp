

import 'package:eccp/viewmodels/evaluation_viewmodel.dart';
import 'package:eccp/views/screens/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/awc_model.dart';

/// ✅ Custom Checkbox Widget
class CustomCheckboxTile extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const CustomCheckboxTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: selected ? Colors.blue.shade50 : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          children: [
            Checkbox(
              value: selected,
              onChanged: (_) => onTap(),
              activeColor: Colors.green,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  color: selected ? Colors.black : Colors.grey[800],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ✅ Main Evaluation Screen
class EvaluationScreen extends StatefulWidget {
  final AwcModel awc;

  const EvaluationScreen({super.key, required this.awc});

  @override
  State<EvaluationScreen> createState() => _EvaluationScreenState();
}

class _EvaluationScreenState extends State<EvaluationScreen> {
  @override
  void initState() {
    super.initState();
    // ✅ Adjust depending on your ViewModel
    Future.microtask(() =>
        Provider.of<EvaluationViewModel>(context, listen: false)
            .loadQuestionsFromApi("https://ivadesigntech.com/anganwadi/api/Question/getQuestionAndOption"));
  }

  /// ✅ Validation to check all questions are answered
  bool allQuestionsAnswered(EvaluationViewModel vm) {
    for (int i = 0; i < vm.questions.length; i++) {
      final question = vm.questions[i];

      if (question.isPerStudent) {
        final count = vm.perQuestionStudentCount[i] ?? 0;
        for (int s = 0; s < count; s++) {
          final gender = vm.studentGenders[s]?[i] ?? '';
          final answers = vm.answersPerStudent[s]?[i] ?? [];
          if (gender.isEmpty || answers.isEmpty) return false;
        }
      } else {
        final answers = vm.answersGeneral[i] ?? [];
        if (answers.isEmpty) return false;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EvaluationViewModel>();
    final awc = widget.awc;
    final canContinue = allQuestionsAnswered(vm);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Evaluation"),
        backgroundColor: const Color(0xFF1F4E79),
        foregroundColor: Colors.white,
      ),
      body: vm.questions.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// ✅ AWC Info Card
                Card(
                  margin: const EdgeInsets.all(12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Division: ${awc.divisionNo}"),
                        Text("AWC Name: ${awc.awcName} (Code: ${awc.awcCode})"),
                        Text("Sector: ${awc.sectorName}"),
                        Text("Address: ${awc.awcAddress}"),
                      ],
                    ),
                  ),
                ),

                /// ✅ Questions List
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: vm.questions.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final question = vm.questions[index];
                      final questionStudentCount =
                          vm.perQuestionStudentCount[index] ?? 0;
                      final isExpanded = vm.expandedQuestions.contains(index);

                      return Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// ✅ Question Header
                            InkWell(
                              onTap: () => vm.toggleExpand(index),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "Q${index + 1}. ${question.question}",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                        ),
                                      ),
                                    ),

                                    /// ✅ Student Counter if per-student
                                    if (question.isPerStudent)
                                      Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.remove_circle),
                                            onPressed: questionStudentCount > 0
                                                ? () => vm
                                                    .decreaseQuestionStudent(index)
                                                : null,
                                          ),
                                          Text("$questionStudentCount"),
                                          IconButton(
                                            icon: const Icon(Icons.add_circle),
                                            onPressed: questionStudentCount <
                                                    vm.childrenCount
                                                ? () => vm
                                                    .increaseQuestionStudent(index)
                                                : null,
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),

                            /// ✅ Question Expanded Options
                            if (isExpanded)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                child: Column(
                                  children: [
                                    /// Per-Student Questions
                                    if (question.isPerStudent &&
                                        questionStudentCount > 0)
                                      Column(
                                        children: List.generate(
                                            questionStudentCount, (studentIndex) {
                                          final gender =
                                              vm.studentGenders[studentIndex]
                                                      ?[index] ??
                                                  "";

                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 6.0),
                                                child: Text(
                                                  "Student ${studentIndex + 1}",
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                              ),

                                              /// Gender Selection
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: RadioListTile<String>(
                                                      title: const Text("Male"),
                                                      value: "Male",
                                                      groupValue: gender,
                                                      onChanged: (val) {
                                                        vm.setStudentGender(
                                                            studentIndex,
                                                            index,
                                                            val!);
                                                      },
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: RadioListTile<String>(
                                                      title: const Text("Female"),
                                                      value: "Female",
                                                      groupValue: gender,
                                                      onChanged: (val) {
                                                        vm.setStudentGender(
                                                            studentIndex,
                                                            index,
                                                            val!);
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              /// Answer Options
                                              ...question.options.entries.map((opt) {
                                                final selected = vm
                                                        .answersPerStudent[
                                                            studentIndex]?[index]
                                                        ?.contains(opt.key) ??
                                                    false;
                                                return CustomCheckboxTile(
                                                  label: opt.value,
                                                  selected: selected,
                                                  onTap: () {
                                                    vm.toggleStudentAnswer(
                                                        studentIndex,
                                                        index,
                                                        opt.key);
                                                  },
                                                );
                                              }),
                                              const Divider(),
                                            ],
                                          );
                                        }),
                                      ),

                                    /// General Question
                                    if (!question.isPerStudent)
                                      Column(
                                        children: question.options.entries
                                            .map((opt) {
                                          final selected = vm
                                                  .answersGeneral[index]
                                                  ?.contains(opt.key) ??
                                              false;
                                          return CustomCheckboxTile(
                                            label: opt.value,
                                            selected: selected,
                                            onTap: () {
                                              vm.toggleGeneralAnswer(
                                                  index, opt.key);
                                            },
                                          );
                                        }).toList(),
                                      ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// ✅ Continue Button
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor:
                          canContinue ? Colors.deepPurple : Colors.grey,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: canContinue
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ChangeNotifierProvider.value(
                                  value: context.read<EvaluationViewModel>(),
                                  child: ResultScreen(awc: widget.awc),
                                ),
                              ),
                            );
                          }
                        : null,
                    child: const Text("Continue"),
                  ),
                ),
              ],
            ),
    );
  }
}
