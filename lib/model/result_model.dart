class ResultModel {
  final String awcCode;
  final String sectorName;
  final String resultId;
  final String anganwadiId;
  final String examDate;
  final String noOfQuestionConducted;
  final String totalQuestionAttempted;
  final String totalQuestionAnswered;
  final String maleAttempted;
  final String femaleAttempted;
  final String maleAnswered;
  final String femaleAnswered;
  final String createdAt;

  ResultModel({
    required this.awcCode,
    required this.sectorName,
    required this.resultId,
    required this.anganwadiId,
    required this.examDate,
    required this.noOfQuestionConducted,
    required this.totalQuestionAttempted,
    required this.totalQuestionAnswered,
    required this.maleAttempted,
    required this.femaleAttempted,
    required this.maleAnswered,
    required this.femaleAnswered,
    required this.createdAt,
  });

  factory ResultModel.fromJson(Map<String, dynamic> json) {
    return ResultModel(
      awcCode: json['awc_code'] ?? '',
      sectorName: json['sector_name'] ?? '',
      resultId: json['result_id'] ?? '',
      anganwadiId: json['anganwadi_id'] ?? '',
      examDate: json['exam_date'] ?? '',
      noOfQuestionConducted: json['no_of_question_conducted'] ?? '',
      totalQuestionAttempted: json['total_question_attempted'] ?? '',
      totalQuestionAnswered: json['total_question_answered'] ?? '',
      maleAttempted: json['male_attempted'] ?? '',
      femaleAttempted: json['female_attempted'] ?? '',
      maleAnswered: json['mail_answered'] ?? '',
      femaleAnswered: json['female_answered'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
