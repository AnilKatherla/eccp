import 'package:eccp/model/awc_model.dart';
import 'package:eccp/views/screens/evaluation_screen.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AwcDetailScreen extends StatelessWidget {
  final AwcModel awc;

  const AwcDetailScreen({super.key, required this.awc});

  /// Open Google Maps link
  Future<void> _openMap(String url) async {
    if (url.isEmpty) return;
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  /// Call phone number
  Future<void> _callPhone(String phone) async {
    if (phone.isEmpty) return;
    final Uri uri = Uri(scheme: "tel", path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(awc.awcName)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // General Info
            _sectionTitle("General Information"),
            _row("Division No:", awc.divisionNo),
            _row("AWC Name:", "${awc.awcName} (Code: ${awc.awcCode})"),
            _row("Sector:", awc.sectorName),
            _row("Address:", awc.awcAddress),
            _rowWithAction(
              "📍 Google Location:",
              awc.awcGoogleLocation,
              action: () => _openMap(awc.awcGoogleLocation),
              actionLabel: "Open in Maps",
            ),
            const SizedBox(height: 16),

            // AWW Details
            _sectionTitle("AWW Details"),
            _row("👩 Name:", awc.awwName),
            _row("🎂 Age:", awc.awwAge),
            _rowWithAction(
              "📞 Phone:",
              awc.awwPhoneNo,
              action: () => _callPhone(awc.awwPhoneNo),
            ),
            _row("🎓 Qualification:", awc.awwQualification),
            _row("💼 Experience:", awc.awwExperience),
            const SizedBox(height: 16),

            // AWH Details
            _sectionTitle("AWH Details"),
            _row("👩 Name:", awc.awhName),
            _row("🎂 Age:", awc.awhAge),
            _row("🎓 Qualification:", awc.awhQualification),
            const SizedBox(height: 16),

            // Children Data
            _sectionTitle("Children Data"),
            _row("Survey (3Y–6Y):", awc.surveyChildren),
            _row("Enrolled (3Y–6Y):", awc.enrolledChildren),
            _row("Total 3+ Years:", awc.threePlusYearOld),
            _row("Total 4+ Years:", awc.fourPlusYearOld),
            _row("Total 5+ Years:", awc.fivePlusYearOld),
            const SizedBox(height: 20),

            // Continue Button to Evaluation
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EvaluationScreen(awc: awc),
                    ),
                  );
                },
                child: const Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Section Title Widget
  Widget _sectionTitle(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue,
            fontSize: 16,
          ),
        ),
      );

  // Normal Row
  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: Text(label)),
            Expanded(flex: 5, child: Text(value)),
          ],
        ),
      );

  // Row with clickable action
  Widget _rowWithAction(String label, String value,
      {VoidCallback? action, String? actionLabel}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: Text(label)),
          Expanded(
            flex: 5,
            child: action != null
                ? InkWell(
                    onTap: action,
                    child: Text(
                      actionLabel ?? value,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  )
                : Text(value),
          ),
        ],
      ),
    );
  }
}
