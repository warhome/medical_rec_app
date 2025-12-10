import 'package:medical_rec_app/store/actions.dart';
import 'package:medical_rec_app/store/app_state.dart';
import 'package:medical_rec_app/store/form_fields.dart';
import 'package:medical_rec_app/store/patient.dart';

AppState appReducer(AppState state, dynamic action) {
  if (action is ToggleLipidLoweringTherapyAction) {
    return state.copyWith(hasLipidLoweringTherapy: action.value);
  }

  if (action is ToggleAntibacterialMedicationAction) {
    return state.copyWith(hasAntibacterialOrPrebioticMedication: action.value);
  }

  if (action is TogglePolypharmacyAction) {
    return state.copyWith(hasPolypharmacy: action.value);
  }

  if (action is ToggleSmokingAction) {
    return state.copyWith(hasSmoking: action.value);
  }

  if (action is UpdateBmiAction) {
    return state.copyWith(bmiIndex: action.bmi);
  }

  if (action is UpdateGfrResultAction) {
    return state.copyWith(
      gfrIndex: action.gfrIndex,
      gfrInterpretation: action.gfrInterpretation,
    );
  }

  if (action is UpdateFloraPredictionAction) {
    return state.copyWith(floraPrediction: action.prediction);
  }

  if (action is UpdateTextFieldAction) {
    switch (action.field) {
      case CalcTextField.surname:
        return state.copyWith(surname: action.value);
      case CalcTextField.name:
        return state.copyWith(name: action.value);
      case CalcTextField.patronymic:
        return state.copyWith(patronymic: action.value);
      case CalcTextField.age:
        return state.copyWith(age: action.value);
      case CalcTextField.diabetDuration:
        return state.copyWith(diabetDuration: action.value);
      case CalcTextField.systolicBloodPressure:
        return state.copyWith(systolicBloodPressureLevel: action.value);
      case CalcTextField.diastolicBloodPressure:
        return state.copyWith(diastolicBloodPressureLevel: action.value);
      case CalcTextField.height:
        return state.copyWith(height: action.value);
      case CalcTextField.weight:
        return state.copyWith(weight: action.value);
      case CalcTextField.glucoseLevel:
        return state.copyWith(glucoseLevel: action.value);
      case CalcTextField.hbA1cLevel:
        return state.copyWith(hbA1cLevel: action.value);
      case CalcTextField.totalCholesterolLevel:
        return state.copyWith(totalCholesterolLevel: action.value);
      case CalcTextField.ldlLevel:
        return state.copyWith(ldlLevel: action.value);
      case CalcTextField.creatinineLevel:
        return state.copyWith(creatinineLevel: action.value);
      case CalcTextField.totalProteinLevel:
        return state.copyWith(totalProteinLevel: action.value);
      case CalcTextField.flora01:
        return state.copyWith(flora01: action.value);
      case CalcTextField.flora02:
        return state.copyWith(flora02: action.value);
      case CalcTextField.flora03:
        return state.copyWith(flora03: action.value);
      case CalcTextField.flora04:
        return state.copyWith(flora04: action.value);
      case CalcTextField.flora05:
        return state.copyWith(flora05: action.value);
      case CalcTextField.flora06:
        return state.copyWith(flora06: action.value);
      case CalcTextField.flora07:
        return state.copyWith(flora07: action.value);
      case CalcTextField.flora08:
        return state.copyWith(flora08: action.value);
      case CalcTextField.flora09:
        return state.copyWith(flora09: action.value);
      case CalcTextField.flora10:
        return state.copyWith(flora10: action.value);
      case CalcTextField.flora11:
        return state.copyWith(flora11: action.value);
      case CalcTextField.flora12:
        return state.copyWith(flora12: action.value);
      case CalcTextField.flora13:
        return state.copyWith(flora13: action.value);
      case CalcTextField.flora14:
        return state.copyWith(flora14: action.value);
      case CalcTextField.flora15:
        return state.copyWith(flora15: action.value);
      case CalcTextField.flora16:
        return state.copyWith(flora16: action.value);
      case CalcTextField.flora17:
        return state.copyWith(flora17: action.value);
      case CalcTextField.flora18:
        return state.copyWith(flora18: action.value);
      case CalcTextField.flora19:
        return state.copyWith(flora19: action.value);
    }
  }

  if (action is UpdateGenderAction) {
    return state.copyWith(gender: action.gender);
  }

  if (action is UpdateDeseaseAction) {
    return state.copyWith(desease: action.desease);
  }

  if (action is UpdateDiabetesTreatmentRegimenAction) {
    return state.copyWith(diabetesTreatmentRegimen: action.regimen);
  }

  if (action is CreateNewPatientAction) {
    return state.copyWith(
      currentPatientId: null,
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
    );
  }

  if (action is SavePatientAction) {
    final updatedPatients = List<PatientInfo>.from(state.patients);
    
    // Если редактируем существующего пациента, обновляем его, иначе добавляем нового
    if (action.patient.id.isNotEmpty) {
      final index = updatedPatients.indexWhere((p) => p.id == action.patient.id);
      if (index >= 0) {
        updatedPatients[index] = action.patient;
      } else {
        updatedPatients.add(action.patient);
      }
    } else {
      updatedPatients.add(action.patient);
    }
    
    return state.copyWith(patients: updatedPatients);
  }

  if (action is LoadPatientAction) {
    return state.copyWith(
      currentPatientId: action.patient.id,
      hasLipidLoweringTherapy: action.patient.hasLipidLoweringTherapy,
      hasAntibacterialOrPrebioticMedication: action.patient.hasAntibacterialOrPrebioticMedication,
      hasPolypharmacy: action.patient.hasPolypharmacy,
      hasSmoking: action.patient.hasSmoking,
      surname: action.patient.surname,
      name: action.patient.name,
      patronymic: action.patient.patronymic,
      age: action.patient.age,
      diabetDuration: action.patient.diabetDuration,
      systolicBloodPressureLevel: action.patient.systolicBloodPressureLevel,
      diastolicBloodPressureLevel: action.patient.diastolicBloodPressureLevel,
      height: action.patient.height,
      weight: action.patient.weight,
      glucoseLevel: action.patient.glucoseLevel,
      hbA1cLevel: action.patient.hbA1cLevel,
      totalCholesterolLevel: action.patient.totalCholesterolLevel,
      ldlLevel: action.patient.ldlLevel,
      creatinineLevel: action.patient.creatinineLevel,
      totalProteinLevel: action.patient.totalProteinLevel,
      flora01: action.patient.flora01,
      flora02: action.patient.flora02,
      flora03: action.patient.flora03,
      flora04: action.patient.flora04,
      flora05: action.patient.flora05,
      flora06: action.patient.flora06,
      flora07: action.patient.flora07,
      flora08: action.patient.flora08,
      flora09: action.patient.flora09,
      flora10: action.patient.flora10,
      flora11: action.patient.flora11,
      flora12: action.patient.flora12,
      flora13: action.patient.flora13,
      flora14: action.patient.flora14,
      flora15: action.patient.flora15,
      flora16: action.patient.flora16,
      flora17: action.patient.flora17,
      flora18: action.patient.flora18,
      flora19: action.patient.flora19,
      gender: action.patient.gender,
      desease: action.patient.desease,
      diabetesTreatmentRegimen: action.patient.diabetesTreatmentRegimen,
      bmiIndex: action.patient.bmiIndex,
      gfrIndex: action.patient.gfrIndex,
      gfrInterpretation: action.patient.gfrInterpretation,
      floraPrediction: action.patient.floraPrediction,
    );
  }

  if (action is ResetFormAction) {
    return state.copyWith(
      currentPatientId: null,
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
    );
  }

  if (action is DeletePatientAction) {
    final updatedPatients = List<PatientInfo>.from(state.patients);
    updatedPatients.removeWhere((p) => p.id == action.patientId);
    
    // Если удаляемый пациент был текущим, сбрасываем currentPatientId
    final newCurrentPatientId = state.currentPatientId == action.patientId
        ? null
        : state.currentPatientId;
    
    return state.copyWith(
      patients: updatedPatients,
      currentPatientId: newCurrentPatientId,
    );
  }

  return state;
}

