import 'package:medical_rec_app/const/enum.dart';

class PatientListInfo {
  final String surname;
  final String name;
  final String patronymic;
  final String age;
  final Gender? gender;

  PatientListInfo({
    required this.surname,
    required this.name,
    required this.patronymic,
    required this.age,
    required this.gender,
  });
}

class PatientInfo {
  final String id;
  final bool hasLipidLoweringTherapy;
  final bool hasAntibacterialOrPrebioticMedication;
  final bool hasPolypharmacy;
  final bool hasSmoking;
  final String surname;
  final String name;
  final String patronymic;
  final String age;
  final String diabetDuration;
  final String systolicBloodPressureLevel;
  final String diastolicBloodPressureLevel;
  final String height;
  final String weight;
  final String glucoseLevel;
  final String hbA1cLevel;
  final String totalCholesterolLevel;
  final String ldlLevel;
  final String creatinineLevel;
  final String totalProteinLevel;
  final String flora01;
  final String flora02;
  final String flora03;
  final String flora04;
  final String flora05;
  final String flora06;
  final String flora07;
  final String flora08;
  final String flora09;
  final String flora10;
  final String flora11;
  final String flora12;
  final String flora13;
  final String flora14;
  final String flora15;
  final String flora16;
  final String flora17;
  final String flora18;
  final String flora19;
  final Gender? gender;
  final Desease? desease;
  final DiabetesTreatmentRegimens? diabetesTreatmentRegimen;
  final String bmiIndex;
  final String gfrIndex;
  final String gfrInterpretation;
  final String floraPrediction;

  PatientInfo({
    required this.id,
    required this.hasLipidLoweringTherapy,
    required this.hasAntibacterialOrPrebioticMedication,
    required this.hasPolypharmacy,
    required this.hasSmoking,
    required this.surname,
    required this.name,
    required this.patronymic,
    required this.age,
    required this.diabetDuration,
    required this.systolicBloodPressureLevel,
    required this.diastolicBloodPressureLevel,
    required this.height,
    required this.weight,
    required this.glucoseLevel,
    required this.hbA1cLevel,
    required this.totalCholesterolLevel,
    required this.ldlLevel,
    required this.creatinineLevel,
    required this.totalProteinLevel,
    required this.flora01,
    required this.flora02,
    required this.flora03,
    required this.flora04,
    required this.flora05,
    required this.flora06,
    required this.flora07,
    required this.flora08,
    required this.flora09,
    required this.flora10,
    required this.flora11,
    required this.flora12,
    required this.flora13,
    required this.flora14,
    required this.flora15,
    required this.flora16,
    required this.flora17,
    required this.flora18,
    required this.flora19,
    required this.gender,
    required this.desease,
    required this.diabetesTreatmentRegimen,
    required this.bmiIndex,
    required this.gfrIndex,
    required this.gfrInterpretation,
    required this.floraPrediction,
  });
}
