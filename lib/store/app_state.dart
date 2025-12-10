import 'package:flutter/foundation.dart';
import 'package:medical_rec_app/const/enum.dart';
import 'package:medical_rec_app/store/patient.dart';

@immutable
class AppState {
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
  final List<PatientInfo> patients;
  final String? currentPatientId;

  const AppState({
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
    required this.patients,
    this.currentPatientId,
  });

  factory AppState.initial() => AppState(
        hasLipidLoweringTherapy: false,
        hasAntibacterialOrPrebioticMedication: false,
        hasPolypharmacy: false,
        hasSmoking: false,
        surname: '',
        name: '',
        patronymic: '',
        age: '',
        diabetDuration: '',
        systolicBloodPressureLevel: '',
        diastolicBloodPressureLevel: '',
        height: '',
        weight: '',
        glucoseLevel: '',
        hbA1cLevel: '',
        totalCholesterolLevel: '',
        ldlLevel: '',
        creatinineLevel: '',
        totalProteinLevel: '',
        flora01: '',
        flora02: '',
        flora03: '',
        flora04: '',
        flora05: '',
        flora06: '',
        flora07: '',
        flora08: '',
        flora09: '',
        flora10: '',
        flora11: '',
        flora12: '',
        flora13: '',
        flora14: '',
        flora15: '',
        flora16: '',
        flora17: '',
        flora18: '',
        flora19: '',
        gender: null,
        desease: null,
        diabetesTreatmentRegimen: null,
        bmiIndex: '—',
        gfrIndex: '—',
        gfrInterpretation: '—',
        floraPrediction: '—',
        patients: [],
        currentPatientId: null,
      );

  AppState copyWith({
    bool? hasLipidLoweringTherapy,
    bool? hasAntibacterialOrPrebioticMedication,
    bool? hasPolypharmacy,
    bool? hasSmoking,
    String? surname,
    String? name,
    String? patronymic,
    String? age,
    String? diabetDuration,
    String? systolicBloodPressureLevel,
    String? diastolicBloodPressureLevel,
    String? height,
    String? weight,
    String? glucoseLevel,
    String? hbA1cLevel,
    String? totalCholesterolLevel,
    String? ldlLevel,
    String? creatinineLevel,
    String? totalProteinLevel,
    String? flora01,
    String? flora02,
    String? flora03,
    String? flora04,
    String? flora05,
    String? flora06,
    String? flora07,
    String? flora08,
    String? flora09,
    String? flora10,
    String? flora11,
    String? flora12,
    String? flora13,
    String? flora14,
    String? flora15,
    String? flora16,
    String? flora17,
    String? flora18,
    String? flora19,
    Gender? gender,
    Desease? desease,
    DiabetesTreatmentRegimens? diabetesTreatmentRegimen,
    String? bmiIndex,
    String? gfrIndex,
    String? gfrInterpretation,
    String? floraPrediction,
    List<PatientInfo>? patients,
    String? currentPatientId,
  }) {
    return AppState(
      hasLipidLoweringTherapy:
          hasLipidLoweringTherapy ?? this.hasLipidLoweringTherapy,
      hasAntibacterialOrPrebioticMedication:
          hasAntibacterialOrPrebioticMedication ??
              this.hasAntibacterialOrPrebioticMedication,
      hasPolypharmacy: hasPolypharmacy ?? this.hasPolypharmacy,
      hasSmoking: hasSmoking ?? this.hasSmoking,
      surname: surname ?? this.surname,
      name: name ?? this.name,
      patronymic: patronymic ?? this.patronymic,
      age: age ?? this.age,
      diabetDuration: diabetDuration ?? this.diabetDuration,
      systolicBloodPressureLevel:
          systolicBloodPressureLevel ?? this.systolicBloodPressureLevel,
      diastolicBloodPressureLevel:
          diastolicBloodPressureLevel ?? this.diastolicBloodPressureLevel,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      glucoseLevel: glucoseLevel ?? this.glucoseLevel,
      hbA1cLevel: hbA1cLevel ?? this.hbA1cLevel,
      totalCholesterolLevel:
          totalCholesterolLevel ?? this.totalCholesterolLevel,
      ldlLevel: ldlLevel ?? this.ldlLevel,
      creatinineLevel: creatinineLevel ?? this.creatinineLevel,
      totalProteinLevel: totalProteinLevel ?? this.totalProteinLevel,
      flora01: flora01 ?? this.flora01,
      flora02: flora02 ?? this.flora02,
      flora03: flora03 ?? this.flora03,
      flora04: flora04 ?? this.flora04,
      flora05: flora05 ?? this.flora05,
      flora06: flora06 ?? this.flora06,
      flora07: flora07 ?? this.flora07,
      flora08: flora08 ?? this.flora08,
      flora09: flora09 ?? this.flora09,
      flora10: flora10 ?? this.flora10,
      flora11: flora11 ?? this.flora11,
      flora12: flora12 ?? this.flora12,
      flora13: flora13 ?? this.flora13,
      flora14: flora14 ?? this.flora14,
      flora15: flora15 ?? this.flora15,
      flora16: flora16 ?? this.flora16,
      flora17: flora17 ?? this.flora17,
      flora18: flora18 ?? this.flora18,
      flora19: flora19 ?? this.flora19,
      gender: gender ?? this.gender,
      desease: desease ?? this.desease,
      diabetesTreatmentRegimen:
          diabetesTreatmentRegimen ?? this.diabetesTreatmentRegimen,
      bmiIndex: bmiIndex ?? this.bmiIndex,
      gfrIndex: gfrIndex ?? this.gfrIndex,
      gfrInterpretation: gfrInterpretation ?? this.gfrInterpretation,
      floraPrediction: floraPrediction ?? this.floraPrediction,
      patients: patients ?? this.patients,
      currentPatientId: currentPatientId ?? this.currentPatientId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AppState &&
        other.hasLipidLoweringTherapy == hasLipidLoweringTherapy &&
        other.hasAntibacterialOrPrebioticMedication ==
            hasAntibacterialOrPrebioticMedication &&
        other.hasPolypharmacy == hasPolypharmacy &&
        other.hasSmoking == hasSmoking &&
        other.surname == surname &&
        other.name == name &&
        other.patronymic == patronymic &&
        other.age == age &&
        other.diabetDuration == diabetDuration &&
        other.systolicBloodPressureLevel == systolicBloodPressureLevel &&
        other.diastolicBloodPressureLevel == diastolicBloodPressureLevel &&
        other.height == height &&
        other.weight == weight &&
        other.glucoseLevel == glucoseLevel &&
        other.hbA1cLevel == hbA1cLevel &&
        other.totalCholesterolLevel == totalCholesterolLevel &&
        other.ldlLevel == ldlLevel &&
        other.creatinineLevel == creatinineLevel &&
        other.totalProteinLevel == totalProteinLevel &&
        other.flora01 == flora01 &&
        other.flora02 == flora02 &&
        other.flora03 == flora03 &&
        other.flora04 == flora04 &&
        other.flora05 == flora05 &&
        other.flora06 == flora06 &&
        other.flora07 == flora07 &&
        other.flora08 == flora08 &&
        other.flora09 == flora09 &&
        other.flora10 == flora10 &&
        other.flora11 == flora11 &&
        other.flora12 == flora12 &&
        other.flora13 == flora13 &&
        other.flora14 == flora14 &&
        other.flora15 == flora15 &&
        other.flora16 == flora16 &&
        other.flora17 == flora17 &&
        other.flora18 == flora18 &&
        other.flora19 == flora19 &&
        other.gender == gender &&
        other.desease == desease &&
        other.diabetesTreatmentRegimen == diabetesTreatmentRegimen &&
        other.bmiIndex == bmiIndex &&
        other.gfrIndex == gfrIndex &&
        other.gfrInterpretation == gfrInterpretation &&
        other.floraPrediction == floraPrediction &&
        listEquals(other.patients, patients) &&
        other.currentPatientId == currentPatientId;
  }

  PatientInfo toPatientInfo() {
    // Если редактируем существующего пациента, используем его ID, иначе генерируем новый
    final patientId = currentPatientId ?? 
        DateTime.now().millisecondsSinceEpoch.toString();
    return PatientInfo(
      id: patientId,
      hasLipidLoweringTherapy: hasLipidLoweringTherapy,
      hasAntibacterialOrPrebioticMedication: hasAntibacterialOrPrebioticMedication,
      hasPolypharmacy: hasPolypharmacy,
      hasSmoking: hasSmoking,
      surname: surname,
      name: name,
      patronymic: patronymic,
      age: age,
      diabetDuration: diabetDuration,
      systolicBloodPressureLevel: systolicBloodPressureLevel,
      diastolicBloodPressureLevel: diastolicBloodPressureLevel,
      height: height,
      weight: weight,
      glucoseLevel: glucoseLevel,
      hbA1cLevel: hbA1cLevel,
      totalCholesterolLevel: totalCholesterolLevel,
      ldlLevel: ldlLevel,
      creatinineLevel: creatinineLevel,
      totalProteinLevel: totalProteinLevel,
      flora01: flora01,
      flora02: flora02,
      flora03: flora03,
      flora04: flora04,
      flora05: flora05,
      flora06: flora06,
      flora07: flora07,
      flora08: flora08,
      flora09: flora09,
      flora10: flora10,
      flora11: flora11,
      flora12: flora12,
      flora13: flora13,
      flora14: flora14,
      flora15: flora15,
      flora16: flora16,
      flora17: flora17,
      flora18: flora18,
      flora19: flora19,
      gender: gender,
      desease: desease,
      diabetesTreatmentRegimen: diabetesTreatmentRegimen,
      bmiIndex: bmiIndex,
      gfrIndex: gfrIndex,
      gfrInterpretation: gfrInterpretation,
      floraPrediction: floraPrediction,
    );
  }

  AppState fromPatientInfo(PatientInfo patient) {
    return copyWith(
      hasLipidLoweringTherapy: patient.hasLipidLoweringTherapy,
      hasAntibacterialOrPrebioticMedication: patient.hasAntibacterialOrPrebioticMedication,
      hasPolypharmacy: patient.hasPolypharmacy,
      hasSmoking: patient.hasSmoking,
      surname: patient.surname,
      name: patient.name,
      patronymic: patient.patronymic,
      age: patient.age,
      diabetDuration: patient.diabetDuration,
      systolicBloodPressureLevel: patient.systolicBloodPressureLevel,
      diastolicBloodPressureLevel: patient.diastolicBloodPressureLevel,
      height: patient.height,
      weight: patient.weight,
      glucoseLevel: patient.glucoseLevel,
      hbA1cLevel: patient.hbA1cLevel,
      totalCholesterolLevel: patient.totalCholesterolLevel,
      ldlLevel: patient.ldlLevel,
      creatinineLevel: patient.creatinineLevel,
      totalProteinLevel: patient.totalProteinLevel,
      flora01: patient.flora01,
      flora02: patient.flora02,
      flora03: patient.flora03,
      flora04: patient.flora04,
      flora05: patient.flora05,
      flora06: patient.flora06,
      flora07: patient.flora07,
      flora08: patient.flora08,
      flora09: patient.flora09,
      flora10: patient.flora10,
      flora11: patient.flora11,
      flora12: patient.flora12,
      flora13: patient.flora13,
      flora14: patient.flora14,
      flora15: patient.flora15,
      flora16: patient.flora16,
      flora17: patient.flora17,
      flora18: patient.flora18,
      flora19: patient.flora19,
      gender: patient.gender,
      desease: patient.desease,
      diabetesTreatmentRegimen: patient.diabetesTreatmentRegimen,
      bmiIndex: patient.bmiIndex,
      gfrIndex: patient.gfrIndex,
      gfrInterpretation: patient.gfrInterpretation,
      floraPrediction: patient.floraPrediction,
    );
  }

  @override
  int get hashCode => Object.hashAll([
        hasLipidLoweringTherapy,
        hasAntibacterialOrPrebioticMedication,
        hasPolypharmacy,
        hasSmoking,
        surname,
        name,
        patronymic,
        age,
        diabetDuration,
        systolicBloodPressureLevel,
        diastolicBloodPressureLevel,
        height,
        weight,
        glucoseLevel,
        hbA1cLevel,
        totalCholesterolLevel,
        ldlLevel,
        creatinineLevel,
        totalProteinLevel,
        flora01,
        flora02,
        flora03,
        flora04,
        flora05,
        flora06,
        flora07,
        flora08,
        flora09,
        flora10,
        flora11,
        flora12,
        flora13,
        flora14,
        flora15,
        flora16,
        flora17,
        flora18,
        flora19,
        gender,
        desease,
        diabetesTreatmentRegimen,
        bmiIndex,
        gfrIndex,
        gfrInterpretation,
        floraPrediction,
        currentPatientId,
        ...patients,
      ]);
  }

