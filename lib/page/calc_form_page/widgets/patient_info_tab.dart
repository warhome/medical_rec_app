import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../const/enum.dart';
import '../../../store/form_fields.dart';

class PatientInfoTab extends StatelessWidget {
  final TextEditingController surnameController;
  final TextEditingController nameController;
  final TextEditingController patronymicController;
  final TextEditingController genderController;
  final TextEditingController deseaseController;
  final TextEditingController diabetesTreatmentRegimensController;
  final TextEditingController ageController;
  final TextEditingController diabetController;
  final TextEditingController systolicBloodPressureLevelController;
  final TextEditingController diastolicBloodPressureLevelController;
  final TextEditingController heightController;
  final TextEditingController weightController;
  final Gender? selectedGender;
  final ValueChanged<Gender?> onGenderChanged;
  final Desease? selectedDesease;
  final DiabetesTreatmentRegimens? selectedTreatment;
  final bool hasLipidLoweringTherapy;
  final bool hasAntibacterialOrPrebioticMedication;
  final bool hasPolypharmacy;
  final bool hasSmoking;
  final String bmiIndex;
  final void Function(CalcTextField field, String value) onFieldChanged;
  final ValueChanged<bool> onLipidLoweringTherapyChanged;
  final ValueChanged<bool> onAntibacterialMedicationChanged;
  final ValueChanged<bool> onPolypharmacyChanged;
  final ValueChanged<bool> onSmokingChanged;
  final ValueChanged<Desease?> onDeseaseChanged;
  final ValueChanged<DiabetesTreatmentRegimens?> onTreatmentChanged;
  final Set<CalcTextField> validationErrors;
  final bool hasGenderError;
  final bool hasDeseaseError;
  final bool hasTreatmentError;

  const PatientInfoTab({
    super.key,
    required this.surnameController,
    required this.nameController,
    required this.patronymicController,
    required this.genderController,
    required this.deseaseController,
    required this.diabetesTreatmentRegimensController,
    required this.ageController,
    required this.diabetController,
    required this.systolicBloodPressureLevelController,
    required this.diastolicBloodPressureLevelController,
    required this.heightController,
    required this.weightController,
    required this.selectedGender,
    required this.selectedDesease,
    required this.selectedTreatment,
    required this.onGenderChanged,
    required this.hasLipidLoweringTherapy,
    required this.hasAntibacterialOrPrebioticMedication,
    required this.hasPolypharmacy,
    required this.hasSmoking,
    required this.bmiIndex,
    required this.onFieldChanged,
    required this.onLipidLoweringTherapyChanged,
    required this.onAntibacterialMedicationChanged,
    required this.onPolypharmacyChanged,
    required this.onSmokingChanged,
    required this.onDeseaseChanged,
    required this.onTreatmentChanged,
    required this.validationErrors,
    required this.hasGenderError,
    required this.hasDeseaseError,
    required this.hasTreatmentError,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTextField(
              controller: surnameController,
              labelText: 'Фамилия',
              keyboardType: TextInputType.text,
              field: CalcTextField.surname,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: nameController,
              labelText: 'Имя',
              keyboardType: TextInputType.text,
              field: CalcTextField.name,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: patronymicController,
              labelText: 'Отчество',
              keyboardType: TextInputType.text,
              field: CalcTextField.patronymic,
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownMenu<Gender>(
                        controller: genderController,
                        enableFilter: true,
                        requestFocusOnTap: true,
                        initialSelection: selectedGender,
                        label: const Text('Пол'),
                        inputDecorationTheme: InputDecorationTheme(
                          filled: true,
                          contentPadding: const EdgeInsets.symmetric(vertical: 5.0),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          errorBorder: hasGenderError
                              ? OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Theme.of(context).colorScheme.error,
                                    width: 1.0,
                                  ),
                                )
                              : null,
                          focusedErrorBorder: hasGenderError
                              ? OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Theme.of(context).colorScheme.error,
                                    width: 2.0,
                                  ),
                                )
                              : null,
                        ),
                        onSelected: onGenderChanged,
                        dropdownMenuEntries: Gender.entries,
                      ),
                      if (hasGenderError) _buildDropdownErrorText(context),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTextField(
                    controller: ageController,
                    labelText: 'Возраст',
                    keyboardType: TextInputType.number,
                    field: CalcTextField.age,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: diabetController,
              labelText:
                  'Длительность течения сахарного диабета 2 типа (лет)',
              keyboardType: TextInputType.number,
              field: CalcTextField.diabetDuration,
            ),
            const SizedBox(height: 16),
            DropdownMenu<Desease>(
              controller: deseaseController,
              enableFilter: true,
              requestFocusOnTap: true,
              initialSelection: selectedDesease,
              label: const Text('Наличие другой соматической патологии'),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 5.0),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                errorBorder: hasDeseaseError
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.error,
                          width: 1.0,
                        ),
                      )
                    : null,
                focusedErrorBorder: hasDeseaseError
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.error,
                          width: 2.0,
                        ),
                      )
                    : null,
              ),
              onSelected: onDeseaseChanged,
              dropdownMenuEntries: Desease.entries,
            ),
            if (hasDeseaseError) _buildDropdownErrorText(context),
            const SizedBox(height: 22),
            DropdownMenu<DiabetesTreatmentRegimens>(
              controller: diabetesTreatmentRegimensController,
              enableFilter: true,
              requestFocusOnTap: true,
              initialSelection: selectedTreatment,
              label: const Text(
                'Использование в лечении сахарного диабета 2 типа следующих схем',
              ),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 5.0),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                errorBorder: hasTreatmentError
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.error,
                          width: 1.0,
                        ),
                      )
                    : null,
                focusedErrorBorder: hasTreatmentError
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.error,
                          width: 2.0,
                        ),
                      )
                    : null,
              ),
              onSelected: onTreatmentChanged,
              dropdownMenuEntries: DiabetesTreatmentRegimens.entries,
            ),
            if (hasTreatmentError) _buildDropdownErrorText(context),
            const SizedBox(height: 16),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Наличие использования гиполипидемической терапии',
              ),
              value: hasLipidLoweringTherapy,
              onChanged: (value) =>
                  onLipidLoweringTherapyChanged(value ?? false),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Принимали ли вы в течение 6 месяцев антибактериальные и/или пробиотические препараты',
              ),
              value: hasAntibacterialOrPrebioticMedication,
              onChanged: (value) =>
                  onAntibacterialMedicationChanged(value ?? false),
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: systolicBloodPressureLevelController,
              labelText:
                  'Уровень систолического артериального давления (мм.рт.ст.)',
              keyboardType: TextInputType.number,
              field: CalcTextField.systolicBloodPressure,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: diastolicBloodPressureLevelController,
              labelText:
                  'Уровень диастолического артериального давления (мм.рт.ст.)',
              keyboardType: TextInputType.number,
              field: CalcTextField.diastolicBloodPressure,
            ),
            const SizedBox(height: 16),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Одновременный прием 5 и более лекарственных препаратов, в том числе БАДов',
              ),
              value: hasPolypharmacy,
              onChanged: (value) => onPolypharmacyChanged(value ?? false),
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: heightController,
              labelText: 'Ваш рост (м)',
              keyboardType: TextInputType.number,
              field: CalcTextField.height,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: weightController,
              labelText: 'Ваш вес (кг)',
              keyboardType: TextInputType.number,
              field: CalcTextField.weight,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text('Ваш ИМТ = $bmiIndex'),
                ),
              ],
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Наличие курения в настоящее время'),
              value: hasSmoking,
              onChanged: (value) => onSmokingChanged(value ?? false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required TextInputType keyboardType,
    required CalcTextField field,
  }) {
    return TextField(
      controller: controller,
      onChanged: (value) => onFieldChanged(field, value),
      decoration: InputDecoration(
        labelText: labelText,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        errorText:
            validationErrors.contains(field) ? 'Обязательное поле' : null,
      ),
      keyboardType: keyboardType,
      inputFormatters: keyboardType == TextInputType.number
          ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))]
          : [],
    );
  }

  Widget _buildDropdownErrorText(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text(
          'Обязательное поле',
          style: TextStyle(
            color: Theme.of(context).colorScheme.error,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

