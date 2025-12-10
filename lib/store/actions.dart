import 'package:medical_rec_app/const/enum.dart';
import 'package:medical_rec_app/store/form_fields.dart';
import 'package:medical_rec_app/store/patient.dart';

class ToggleLipidLoweringTherapyAction {
  final bool value;
  ToggleLipidLoweringTherapyAction(this.value);
}

class ToggleAntibacterialMedicationAction {
  final bool value;
  ToggleAntibacterialMedicationAction(this.value);
}

class TogglePolypharmacyAction {
  final bool value;
  TogglePolypharmacyAction(this.value);
}

class ToggleSmokingAction {
  final bool value;
  ToggleSmokingAction(this.value);
}

class UpdateBmiAction {
  final String bmi;
  UpdateBmiAction(this.bmi);
}

class UpdateGfrResultAction {
  final String gfrIndex;
  final String gfrInterpretation;
  UpdateGfrResultAction({
    required this.gfrIndex,
    required this.gfrInterpretation,
  });
}

class UpdateFloraPredictionAction {
  final String prediction;
  UpdateFloraPredictionAction(this.prediction);
}

class UpdateTextFieldAction {
  final CalcTextField field;
  final String value;
  UpdateTextFieldAction(this.field, this.value);
}

class UpdateGenderAction {
  final Gender? gender;
  UpdateGenderAction(this.gender);
}

class UpdateDeseaseAction {
  final Desease? desease;
  UpdateDeseaseAction(this.desease);
}

class UpdateDiabetesTreatmentRegimenAction {
  final DiabetesTreatmentRegimens? regimen;
  UpdateDiabetesTreatmentRegimenAction(this.regimen);
}

class CreateNewPatientAction {
  CreateNewPatientAction();
}

class SavePatientAction {
  final PatientInfo patient;
  SavePatientAction(this.patient);
}

class LoadPatientAction {
  final PatientInfo patient;
  LoadPatientAction(this.patient);
}

class ResetFormAction {
  ResetFormAction();
}

class DeletePatientAction {
  final String patientId;
  DeletePatientAction(this.patientId);
}

