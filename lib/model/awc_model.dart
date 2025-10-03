// lib/model/awc_model.dart
class AwcModel {
  final String anganwadiId;
  final String divisionNo;
  final String sectorName;
  final String awcCode;
  final String awcName;
  final String awwName;
  final String awwAge;
  final String awwPhoneNo;
  final String awwQualification;
  final String awwExperience;
  final String awcAddress;
  final String awcGoogleLocation;
  final String awhName;
  final String awhAge;
  final String awhQualification;
  final String surveyChildren;       
  final String enrolledChildren;     
  final String threePlusYearOld;
  final String fourPlusYearOld;
  final String fivePlusYearOld;
  final String isActive;

  AwcModel({
    required this.anganwadiId,
    required this.divisionNo,
    required this.sectorName,
    required this.awcCode,
    required this.awcName,
    required this.awwName,
    required this.awwAge,
    required this.awwPhoneNo,
    required this.awwQualification,
    required this.awwExperience,
    required this.awcAddress,
    required this.awcGoogleLocation,
    required this.awhName,
    required this.awhAge,
    required this.awhQualification,
    required this.surveyChildren,
    required this.enrolledChildren,
    required this.threePlusYearOld,
    required this.fourPlusYearOld,
    required this.fivePlusYearOld,
    required this.isActive,
  });

  factory AwcModel.fromJson(Map<String, dynamic> json) {
    return AwcModel(
      anganwadiId: json['anganwadi_id']?.toString() ?? '',
      divisionNo: json['division_no']?.toString() ?? '',
      sectorName: json['sector_name']?.toString() ?? '',
      awcCode: json['awc_code']?.toString() ?? '',
      awcName: json['awc_name']?.toString() ?? '',
      awwName: json['aww_name']?.toString() ?? '',
      awwAge: json['aww_age']?.toString() ?? '',
      awwPhoneNo: json['aww_phone_no']?.toString() ?? '',
      awwQualification: json['aww_qualification']?.toString() ?? '',
      awwExperience: json['aww_experience']?.toString() ?? '',
      awcAddress: json['awc_address']?.toString() ?? '',
      awcGoogleLocation: json['awc_ggogle_location']?.toString() ?? '',
      awhName: json['awh_name']?.toString() ?? '',
      awhAge: json['awh_age']?.toString() ?? '',
      awhQualification: json['awh_qualification']?.toString() ?? '',
      surveyChildren: json['survey_children_3_to_6_year']?.toString() ?? '',
      enrolledChildren: json['enrolled_children_3_6_year']?.toString() ?? '',
      threePlusYearOld: json['three_plus_year_old']?.toString() ?? '',
      fourPlusYearOld: json['four_plus_year_old']?.toString() ?? '',
      fivePlusYearOld: json['five_plus_year_old']?.toString() ?? '',
      isActive: json['is_active']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'anganwadi_id': anganwadiId,
      'division_no': divisionNo,
      'sector_name': sectorName,
      'awc_code': awcCode,
      'awc_name': awcName,
      'aww_name': awwName,
      'aww_age': awwAge,
      'aww_phone_no': awwPhoneNo,
      'aww_qualification': awwQualification,
      'aww_experience': awwExperience,
      'awc_address': awcAddress,
      'awc_ggogle_location': awcGoogleLocation,
      'awh_name': awhName,
      'awh_age': awhAge,
      'awh_qualification': awhQualification,
      'survey_children_3_to_6_year': surveyChildren,
      'enrolled_children_3_6_year': enrolledChildren,
      'three_plus_year_old': threePlusYearOld,
      'four_plus_year_old': fourPlusYearOld,
      'five_plus_year_old': fivePlusYearOld,
      'is_active': isActive,
    };
  }
}
