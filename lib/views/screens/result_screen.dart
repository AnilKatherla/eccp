

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/awc_model.dart';
import '../../viewmodels/result_viewmodel.dart';

class ResultScreen extends StatefulWidget {
  final AwcModel awc; // ✅ Added

  const ResultScreen({super.key, required this.awc}); // ✅ Modified

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  void initState() {
    super.initState();
    // ✅ Fetch results from API (you can filter with widget.awc.awcCode if needed)
    Future.microtask(() =>
        Provider.of<ResultViewModel>(context, listen: false)
            .fetchResults("https://ivadesigntech.com/anganwadi/api/Question/getExamResults"));
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ResultViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Exam Results"),
        backgroundColor: const Color(0xFF1F4E79),
        foregroundColor: Colors.white,
      ),
      body: vm.results.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: vm.results.length,
              itemBuilder: (context, index) {
                final result = vm.results[index];

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// ✅ Show AWC passed from EvaluationScreen
                        Text(
                          "AWC: ${widget.awc.awcName} (${widget.awc.awcCode})",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text("Division: ${widget.awc.divisionNo}"),
                        Text("Sector: ${widget.awc.sectorName}"),
                        Text("Address: ${widget.awc.awcAddress}"),
                        const Divider(),

                        /// ✅ API Results
                        Text("Sector from API: ${result.sectorName}"),
                        Text("Exam Date: ${result.examDate}"),
                        const SizedBox(height: 8),
                        Text(
                            "Questions Conducted: ${result.noOfQuestionConducted}"),
                        Text(
                            "Attempted: ${result.totalQuestionAttempted}, Answered: ${result.totalQuestionAnswered}"),
                        const SizedBox(height: 8),
                        Text(
                            "Male Attempted: ${result.maleAttempted}, Female Attempted: ${result.femaleAttempted}"),
                        Text(
                            "Male Answered: ${result.maleAnswered}, Female Answered: ${result.femaleAnswered}"),
                        const SizedBox(height: 4),
                        Text(
                          "Created At: ${result.createdAt}",
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
