import 'dart:convert';
import 'package:redux/redux.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:medical_rec_app/store/app_state.dart';
import 'package:medical_rec_app/store/patient.dart';
import 'package:medical_rec_app/const/enum.dart';

class PersistMiddleware implements MiddlewareClass<AppState> {
  static const String _patientsKey = 'patients_list';

  @override
  void call(Store<AppState> store, dynamic action, NextDispatcher next) {
    next(action);
    
    // Сохраняем список пациентов после каждого действия
    _savePatients(store.state.patients);
  }

  Future<void> _savePatients(List<PatientInfo> patients) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final patientsJson = patients.map((p) => _patientToJson(p)).toList();
      await prefs.setString(_patientsKey, jsonEncode(patientsJson));
    } catch (e) {
      // Игнорируем ошибки сохранения
      print('Error saving patients: $e');
    }
  }

  Map<String, dynamic> _patientToJson(PatientInfo patient) {
    return {
      'id': patient.id,
      'hasLipidLoweringTherapy': patient.hasLipidLoweringTherapy,
      'hasAntibacterialOrPrebioticMedication': patient.hasAntibacterialOrPrebioticMedication,
      'hasPolypharmacy': patient.hasPolypharmacy,
      'hasSmoking': patient.hasSmoking,
      'surname': patient.surname,
      'name': patient.name,
      'patronymic': patient.patronymic,
      'age': patient.age,
      'diabetDuration': patient.diabetDuration,
      'systolicBloodPressureLevel': patient.systolicBloodPressureLevel,
      'diastolicBloodPressureLevel': patient.diastolicBloodPressureLevel,
      'height': patient.height,
      'weight': patient.weight,
      'glucoseLevel': patient.glucoseLevel,
      'hbA1cLevel': patient.hbA1cLevel,
      'totalCholesterolLevel': patient.totalCholesterolLevel,
      'ldlLevel': patient.ldlLevel,
      'creatinineLevel': patient.creatinineLevel,
      'totalProteinLevel': patient.totalProteinLevel,
      'flora01': patient.flora01,
      'flora02': patient.flora02,
      'flora03': patient.flora03,
      'flora04': patient.flora04,
      'flora05': patient.flora05,
      'flora06': patient.flora06,
      'flora07': patient.flora07,
      'flora08': patient.flora08,
      'flora09': patient.flora09,
      'flora10': patient.flora10,
      'flora11': patient.flora11,
      'flora12': patient.flora12,
      'flora13': patient.flora13,
      'flora14': patient.flora14,
      'flora15': patient.flora15,
      'flora16': patient.flora16,
      'flora17': patient.flora17,
      'flora18': patient.flora18,
      'flora19': patient.flora19,
      'gender': patient.gender?.value,
      'desease': patient.desease?.value,
      'diabetesTreatmentRegimen': patient.diabetesTreatmentRegimen?.value,
      'bmiIndex': patient.bmiIndex,
      'gfrIndex': patient.gfrIndex,
      'gfrInterpretation': patient.gfrInterpretation,
      'floraPrediction': patient.floraPrediction,
    };
  }

  static Future<List<PatientInfo>> loadPatients() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final patientsJsonString = prefs.getString(_patientsKey);
      if (patientsJsonString == null) {
        return [];
      }
      final patientsJson = jsonDecode(patientsJsonString) as List<dynamic>;
      return patientsJson.map((json) => _patientFromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      print('Error loading patients: $e');
      return [];
    }
  }

  static PatientInfo _patientFromJson(Map<String, dynamic> json) {
    // Если id отсутствует в старых данных, генерируем новый
    final id = json['id'] as String? ?? DateTime.now().millisecondsSinceEpoch.toString();
    return PatientInfo(
      id: id,
      hasLipidLoweringTherapy: json['hasLipidLoweringTherapy'] as bool? ?? false,
      hasAntibacterialOrPrebioticMedication: json['hasAntibacterialOrPrebioticMedication'] as bool? ?? false,
      hasPolypharmacy: json['hasPolypharmacy'] as bool? ?? false,
      hasSmoking: json['hasSmoking'] as bool? ?? false,
      surname: json['surname'] as String? ?? '',
      name: json['name'] as String? ?? '',
      patronymic: json['patronymic'] as String? ?? '',
      age: json['age'] as String? ?? '',
      diabetDuration: json['diabetDuration'] as String? ?? '',
      systolicBloodPressureLevel: json['systolicBloodPressureLevel'] as String? ?? '',
      diastolicBloodPressureLevel: json['diastolicBloodPressureLevel'] as String? ?? '',
      height: json['height'] as String? ?? '',
      weight: json['weight'] as String? ?? '',
      glucoseLevel: json['glucoseLevel'] as String? ?? '',
      hbA1cLevel: json['hbA1cLevel'] as String? ?? '',
      totalCholesterolLevel: json['totalCholesterolLevel'] as String? ?? '',
      ldlLevel: json['ldlLevel'] as String? ?? '',
      creatinineLevel: json['creatinineLevel'] as String? ?? '',
      totalProteinLevel: json['totalProteinLevel'] as String? ?? '',
      flora01: json['flora01'] as String? ?? '',
      flora02: json['flora02'] as String? ?? '',
      flora03: json['flora03'] as String? ?? '',
      flora04: json['flora04'] as String? ?? '',
      flora05: json['flora05'] as String? ?? '',
      flora06: json['flora06'] as String? ?? '',
      flora07: json['flora07'] as String? ?? '',
      flora08: json['flora08'] as String? ?? '',
      flora09: json['flora09'] as String? ?? '',
      flora10: json['flora10'] as String? ?? '',
      flora11: json['flora11'] as String? ?? '',
      flora12: json['flora12'] as String? ?? '',
      flora13: json['flora13'] as String? ?? '',
      flora14: json['flora14'] as String? ?? '',
      flora15: json['flora15'] as String? ?? '',
      flora16: json['flora16'] as String? ?? '',
      flora17: json['flora17'] as String? ?? '',
      flora18: json['flora18'] as String? ?? '',
      flora19: json['flora19'] as String? ?? '',
      gender: _parseGender(json['gender'] as String?),
      desease: _parseDesease(json['desease'] as String?),
      diabetesTreatmentRegimen: _parseDiabetesTreatmentRegimen(json['diabetesTreatmentRegimen'] as String?),
      bmiIndex: json['bmiIndex'] as String? ?? '—',
      gfrIndex: json['gfrIndex'] as String? ?? '—',
      gfrInterpretation: json['gfrInterpretation'] as String? ?? '—',
      floraPrediction: json['floraPrediction'] as String? ?? '—',
    );
  }

  static Gender? _parseGender(String? value) {
    if (value == null) return null;
    return Gender.values.firstWhere(
      (g) => g.value == value,
      orElse: () => Gender.man,
    );
  }

  static Desease? _parseDesease(String? value) {
    if (value == null) return null;
    return Desease.values.firstWhere(
      (d) => d.value == value,
      orElse: () => Desease.none,
    );
  }

  static DiabetesTreatmentRegimens? _parseDiabetesTreatmentRegimen(String? value) {
    if (value == null) return null;
    return DiabetesTreatmentRegimens.values.firstWhere(
      (r) => r.value == value,
      orElse: () => DiabetesTreatmentRegimens.none,
    );
  }
}

