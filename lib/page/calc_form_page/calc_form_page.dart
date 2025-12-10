import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:medical_rec_app/store/actions.dart';
import 'package:medical_rec_app/store/app_state.dart';
import 'package:medical_rec_app/store/form_fields.dart';
import 'package:redux/redux.dart';

import '../../const/enum.dart';
import 'widgets/blood_analysis_tab.dart';
import 'widgets/flora_calculator_tab.dart';
import 'widgets/patient_info_tab.dart';
import 'widgets/result_tab.dart';

class CalcFormPage extends StatefulWidget {
  const CalcFormPage({super.key});

  @override
  State<CalcFormPage> createState() => _CalcFormPageState();
}

class _CalcFormPageState extends State<CalcFormPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  late TextEditingController surnameController;
  late TextEditingController nameController;
  late TextEditingController patronymicController;
  late TextEditingController genderController;
  late TextEditingController deseaseController;
  late TextEditingController diabetesTreatmentRegimensController;
  late TextEditingController ageController;
  late TextEditingController diabetController;
  late TextEditingController systolicBloodPressureLevelController;
  late TextEditingController diastolicBloodPressureLevelController;
  late TextEditingController heightController;
  late TextEditingController weightController;
  late TextEditingController glucoseLevelController;
  late TextEditingController hbA1cLevelController;
  late TextEditingController totalCholesterolLevelController;
  late TextEditingController ldlLevelController;
  late TextEditingController creatinineLevelController;
  late TextEditingController totalProteinLevelController;
  late final List<FloraFieldData> floraFields;
  final Set<CalcTextField> _patientValidationErrors = <CalcTextField>{};
  final Set<CalcTextField> _bloodValidationErrors = <CalcTextField>{};
  bool _isGenderMissing = false;
  bool _isDeseaseMissing = false;
  bool _isTreatmentMissing = false;
  String? _lastSyncedPatientId;

  @override
  void initState() {
    super.initState();

    tabController = TabController(length: 4, vsync: this);
    surnameController = TextEditingController();
    nameController = TextEditingController();
    patronymicController = TextEditingController();
    genderController = TextEditingController();
    deseaseController = TextEditingController();
    diabetesTreatmentRegimensController = TextEditingController();
    ageController = TextEditingController();
    diabetController = TextEditingController();
    systolicBloodPressureLevelController = TextEditingController();
    diastolicBloodPressureLevelController = TextEditingController();
    heightController = TextEditingController();
    weightController = TextEditingController();
    glucoseLevelController = TextEditingController();
    hbA1cLevelController = TextEditingController();
    totalCholesterolLevelController = TextEditingController();
    ldlLevelController = TextEditingController();
    creatinineLevelController = TextEditingController();
    totalProteinLevelController = TextEditingController();
    floraFields = [
      FloraFieldData(
        floraCode: 'flora01',
        description: 'Bifidobacterium spp.',
        field: CalcTextField.flora01,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora02',
        description: 'Lactobacillus spp.',
        field: CalcTextField.flora02,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora03',
        description: 'Bacteroides spp.',
        field: CalcTextField.flora03,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora04',
        description: 'Faecalibacterium spp.',
        field: CalcTextField.flora04,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora05',
        description: 'Prevotella spp.',
        field: CalcTextField.flora05,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora06',
        description: 'Akkermansia spp.',
        field: CalcTextField.flora06,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora07',
        description: 'Alistipes spp.',
        field: CalcTextField.flora07,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora08',
        description: 'Blautia spp.',
        field: CalcTextField.flora08,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora09',
        description: 'Dorea spp.',
        field: CalcTextField.flora09,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora10',
        description: 'Holdemanella spp.',
        field: CalcTextField.flora10,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora11',
        description: 'Bilophila spp.',
        field: CalcTextField.flora11,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora12',
        description: 'Desulfovibrio spp.',
        field: CalcTextField.flora12,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora13',
        description: 'Methanobrevibacter spp.',
        field: CalcTextField.flora13,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora14',
        description: 'Fusobacterium spp.',
        field: CalcTextField.flora14,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora15',
        description: 'Klebsiella spp.',
        field: CalcTextField.flora15,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora16',
        description: 'Escherichia/Shigella spp.',
        field: CalcTextField.flora16,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora17',
        description: 'Clostridium spp.',
        field: CalcTextField.flora17,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora18',
        description: 'Enterobacter spp.',
        field: CalcTextField.flora18,
        controller: TextEditingController(),
      ),
      FloraFieldData(
        floraCode: 'flora19',
        description: 'Campylobacter spp.',
        field: CalcTextField.flora19,
        controller: TextEditingController(),
      ),
    ];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Синхронизируем контроллеры с данными из store при изменении зависимостей
    _syncControllersWithState();
  }

  void _syncControllersWithState() {
    final store = StoreProvider.of<AppState>(context, listen: false);
    final state = store.state;

    // Синхронизируем контроллеры при изменении ID пациента или при первой загрузке
    final shouldSync = _lastSyncedPatientId != state.currentPatientId;
    if (shouldSync) {
      _lastSyncedPatientId = state.currentPatientId;
    }

    // Обновляем текстовые контроллеры (всегда проверяем, чтобы не пропустить изменения)
    if (shouldSync || surnameController.text != state.surname) {
      surnameController.text = state.surname;
    }
    if (shouldSync || nameController.text != state.name) {
      nameController.text = state.name;
    }
    if (shouldSync || patronymicController.text != state.patronymic) {
      patronymicController.text = state.patronymic;
    }
    if (shouldSync || ageController.text != state.age) {
      ageController.text = state.age;
    }
    if (shouldSync || diabetController.text != state.diabetDuration) {
      diabetController.text = state.diabetDuration;
    }
    if (shouldSync ||
        systolicBloodPressureLevelController.text !=
            state.systolicBloodPressureLevel) {
      systolicBloodPressureLevelController.text =
          state.systolicBloodPressureLevel;
    }
    if (shouldSync ||
        diastolicBloodPressureLevelController.text !=
            state.diastolicBloodPressureLevel) {
      diastolicBloodPressureLevelController.text =
          state.diastolicBloodPressureLevel;
    }
    if (shouldSync || heightController.text != state.height) {
      heightController.text = state.height;
    }
    if (shouldSync || weightController.text != state.weight) {
      weightController.text = state.weight;
    }
    if (shouldSync || glucoseLevelController.text != state.glucoseLevel) {
      glucoseLevelController.text = state.glucoseLevel;
    }
    if (shouldSync || hbA1cLevelController.text != state.hbA1cLevel) {
      hbA1cLevelController.text = state.hbA1cLevel;
    }
    if (shouldSync ||
        totalCholesterolLevelController.text != state.totalCholesterolLevel) {
      totalCholesterolLevelController.text = state.totalCholesterolLevel;
    }
    if (shouldSync || ldlLevelController.text != state.ldlLevel) {
      ldlLevelController.text = state.ldlLevel;
    }
    if (shouldSync || creatinineLevelController.text != state.creatinineLevel) {
      creatinineLevelController.text = state.creatinineLevel;
    }
    if (shouldSync ||
        totalProteinLevelController.text != state.totalProteinLevel) {
      totalProteinLevelController.text = state.totalProteinLevel;
    }

    // Обновляем контроллеры flora
    final floraValues = [
      state.flora01,
      state.flora02,
      state.flora03,
      state.flora04,
      state.flora05,
      state.flora06,
      state.flora07,
      state.flora08,
      state.flora09,
      state.flora10,
      state.flora11,
      state.flora12,
      state.flora13,
      state.flora14,
      state.flora15,
      state.flora16,
      state.flora17,
      state.flora18,
      state.flora19,
    ];
    for (int i = 0; i < floraFields.length && i < floraValues.length; i++) {
      if (shouldSync || floraFields[i].controller.text != floraValues[i]) {
        floraFields[i].controller.text = floraValues[i];
      }
    }
  }

  @override
  void dispose() {
    surnameController.dispose();
    nameController.dispose();
    patronymicController.dispose();
    genderController.dispose();
    deseaseController.dispose();
    diabetesTreatmentRegimensController.dispose();
    ageController.dispose();
    diabetController.dispose();
    systolicBloodPressureLevelController.dispose();
    diastolicBloodPressureLevelController.dispose();
    heightController.dispose();
    weightController.dispose();
    glucoseLevelController.dispose();
    hbA1cLevelController.dispose();
    totalCholesterolLevelController.dispose();
    ldlLevelController.dispose();
    creatinineLevelController.dispose();
    totalProteinLevelController.dispose();
    for (final field in floraFields) {
      field.controller.dispose();
    }
    tabController.dispose();

    super.dispose();
  }

  void _calculate() {
    if (_validateFirstAndSecondTabs()) {
      tabController.animateTo(3);
    }
  }

  void _save() {
    if (_validateMinimalRequiredFields()) {
      final store = StoreProvider.of<AppState>(context, listen: false);
      final state = store.state;

      final patientInfo = state.toPatientInfo();
      store.dispatch(SavePatientAction(patientInfo));
      _showValidationMessage('Данные пациента сохранены');
    }
  }

  bool _validateMinimalRequiredFields() {
    final store = StoreProvider.of<AppState>(context, listen: false);
    final state = store.state;

    final missingFields = <CalcTextField>{};
    if (state.surname.trim().isEmpty) {
      missingFields.add(CalcTextField.surname);
    }
    if (state.name.trim().isEmpty) {
      missingFields.add(CalcTextField.name);
    }
    if (state.patronymic.trim().isEmpty) {
      missingFields.add(CalcTextField.patronymic);
    }
    if (state.age.trim().isEmpty) {
      missingFields.add(CalcTextField.age);
    }

    final isGenderMissing = state.gender == null;

    if (missingFields.isNotEmpty || isGenderMissing) {
      setState(() {
        _patientValidationErrors
          ..clear()
          ..addAll(missingFields);
        _isGenderMissing = isGenderMissing;
        _isDeseaseMissing = false;
        _isTreatmentMissing = false;
        _bloodValidationErrors.clear();
      });
      tabController.animateTo(0);
      _showValidationMessage(
        'Для сохранения заполните обязательные поля: ФИО, возраст и пол.',
      );
      return false;
    }

    setState(() {
      _patientValidationErrors.clear();
      _bloodValidationErrors.clear();
      _isGenderMissing = false;
      _isDeseaseMissing = false;
      _isTreatmentMissing = false;
    });
    return true;
  }

  void _updateBmi() {
    final store = StoreProvider.of<AppState>(context, listen: false);
    final height = _parseInput(store.state.height);
    final weight = _parseInput(store.state.weight);

    if (height != null && height > 0 && weight != null && weight > 0) {
      final bmi = weight / math.pow(height, 2);
      store.dispatch(UpdateBmiAction(bmi.toStringAsFixed(2)));
    } else {
      store.dispatch(UpdateBmiAction('—'));
    }
  }

  void _calculateGfr() {
    final store = StoreProvider.of<AppState>(context, listen: false);
    final state = store.state;
    final gender = state.gender;
    final age = _parseInput(state.age);
    final heightMeters = _parseInput(state.height);
    final weightKg = _parseInput(state.weight);
    final creatinineUmol = _parseInput(state.creatinineLevel);

    if (gender == null ||
        age == null ||
        heightMeters == null ||
        weightKg == null ||
        creatinineUmol == null) {
      store.dispatch(
        UpdateGfrResultAction(
          gfrIndex:
              'Заполните пол, возраст, рост, вес и уровень креатинина для расчета',
          gfrInterpretation: 'Нет данных для интерпретации',
        ),
      );
      return;
    }

    if (age <= 0 || heightMeters <= 0 || weightKg <= 0 || creatinineUmol <= 0) {
      store.dispatch(
        UpdateGfrResultAction(
          gfrIndex: 'Проверьте корректность введённых данных',
          gfrInterpretation: 'Нет данных для интерпретации',
        ),
      );
      return;
    }

    final creatinineMgDl = creatinineUmol / 88.4;
    final double ratioBase = gender == Gender.woman ? 0.7 : 0.9;
    final bool isLowCreatinine = gender == Gender.woman
        ? creatinineUmol <= 62
        : creatinineUmol <= 80;
    final double exponent = isLowCreatinine
        ? (gender == Gender.woman ? -0.328 : -0.412)
        : -1.210;
    final double coefficient = gender == Gender.woman ? 144 : 141;

    final double ratio = creatinineMgDl / ratioBase;
    if (ratio <= 0) {
      store.dispatch(
        UpdateGfrResultAction(
          gfrIndex: 'Проверьте значение креатинина',
          gfrInterpretation: 'Нет данных для интерпретации',
        ),
      );
      return;
    }

    final double baseGfr =
        coefficient *
        math.pow(0.993, age).toDouble() *
        math.pow(ratio, exponent).toDouble();

    final double heightCm = heightMeters * 100;
    final double bodySurfaceArea =
        0.007184 *
        math.pow(heightCm, 0.725).toDouble() *
        math.pow(weightKg, 0.425).toDouble();
    final double adjustedGfr = baseGfr * (bodySurfaceArea / 1.73);

    store.dispatch(
      UpdateGfrResultAction(
        gfrIndex: adjustedGfr.isFinite
            ? '${adjustedGfr.toStringAsFixed(1)} мл/мин'
            : 'Не удалось рассчитать СКФ',
        gfrInterpretation: adjustedGfr.isFinite
            ? _interpretGfrValue(adjustedGfr)
            : 'Нет данных для интерпретации',
      ),
    );
  }

  void _handleGenderChanged(Gender? gender) {
    final store = StoreProvider.of<AppState>(context, listen: false);
    store.dispatch(UpdateGenderAction(gender));
    if (_isGenderMissing && gender != null) {
      setState(() {
        _isGenderMissing = false;
      });
    }
  }

  void _handleDeseaseChanged(Desease? desease) {
    final store = StoreProvider.of<AppState>(context, listen: false);
    store.dispatch(UpdateDeseaseAction(desease));
    if (_isDeseaseMissing && desease != null) {
      setState(() {
        _isDeseaseMissing = false;
      });
    }
  }

  void _handleTreatmentChanged(DiabetesTreatmentRegimens? regimen) {
    final store = StoreProvider.of<AppState>(context, listen: false);
    store.dispatch(UpdateDiabetesTreatmentRegimenAction(regimen));
    if (_isTreatmentMissing && regimen != null) {
      setState(() {
        _isTreatmentMissing = false;
      });
    }
  }

  void _handleTextFieldChanged(CalcTextField field, String value) {
    final store = StoreProvider.of<AppState>(context, listen: false);
    store.dispatch(UpdateTextFieldAction(field, value));
    if (_bloodValidationErrors.contains(field) ||
        _patientValidationErrors.contains(field)) {
      setState(() {
        _patientValidationErrors.remove(field);
        _bloodValidationErrors.remove(field);
      });
    }
    if (field == CalcTextField.height || field == CalcTextField.weight) {
      _updateBmi();
    }
  }

  void _calculateFloraPrediction() {
    final store = StoreProvider.of<AppState>(context, listen: false);
    final state = store.state;

    double safeValue(String raw) {
      final parsed = _parseInput(raw);
      if (parsed == null) {
        return 0;
      }
      if (parsed.isNaN || parsed.isInfinite) {
        return 0;
      }
      if (parsed < 0) {
        return 0;
      }
      if (parsed > 100) {
        return 100;
      }
      return parsed;
    }

    final flora01 = safeValue(state.flora01);
    final flora02 = safeValue(state.flora02);
    final flora03 = safeValue(state.flora03);
    final flora04 = safeValue(state.flora04);
    final flora05 = safeValue(state.flora05);
    final flora06 = safeValue(state.flora06);
    final flora07 = safeValue(state.flora07);
    final flora08 = safeValue(state.flora08);
    final flora09 = safeValue(state.flora09);
    final flora10 = safeValue(state.flora10);
    final flora11 = safeValue(state.flora11);
    final flora12 = safeValue(state.flora12);
    final flora13 = safeValue(state.flora13);
    final flora14 = safeValue(state.flora14);
    final flora15 = safeValue(state.flora15);
    final flora16 = safeValue(state.flora16);
    final flora17 = safeValue(state.flora17);
    final flora18 = safeValue(state.flora18);
    final flora19 = safeValue(state.flora19);

    final prediction =
        0.465913 -
        0.0271572 * flora01 +
        0.0399254 * flora02 -
        0.0165383 * flora03 -
        0.0110521 * flora04 +
        0.0180827 * flora05 -
        0.0334038 * flora06 +
        0.00138898 * flora07 +
        0.0974163 * flora08 -
        0.0327063 * flora09 -
        0.0645469 * flora10 +
        0.132709 * flora11 +
        0.0495197 * flora12 +
        0.116148 * flora13 -
        0.0409887 * flora14 -
        0.00614291 * flora15 -
        0.0355506 * flora16 +
        0.00561337 * flora17 -
        0.0247992 * flora18 -
        0.0503733 * flora19;

    store.dispatch(UpdateFloraPredictionAction(prediction.toStringAsFixed(3)));
  }

  bool _validateFirstAndSecondTabs() {
    final store = StoreProvider.of<AppState>(context, listen: false);
    final state = store.state;

    final missingPatientFields = _findMissingPatientFields(state);
    final isGenderMissing = state.gender == null;
    final isDeseaseMissing = state.desease == null;
    final isTreatmentMissing = state.diabetesTreatmentRegimen == null;
    final hasPatientErrors =
        missingPatientFields.isNotEmpty ||
        isGenderMissing ||
        isDeseaseMissing ||
        isTreatmentMissing;
    if (hasPatientErrors) {
      setState(() {
        _patientValidationErrors
          ..clear()
          ..addAll(missingPatientFields);
        _isGenderMissing = isGenderMissing;
        _isDeseaseMissing = isDeseaseMissing;
        _isTreatmentMissing = isTreatmentMissing;
        _bloodValidationErrors.clear();
      });
      tabController.animateTo(0);
      _showValidationMessage(
        'Заполните обязательные поля на вкладке «Данные пациента».',
      );
      return false;
    }

    final missingBloodFields = _findMissingBloodFields(state);
    if (missingBloodFields.isNotEmpty) {
      setState(() {
        _bloodValidationErrors
          ..clear()
          ..addAll(missingBloodFields);
        _patientValidationErrors.clear();
        _isGenderMissing = false;
        _isDeseaseMissing = false;
        _isTreatmentMissing = false;
      });
      tabController.animateTo(1);
      _showValidationMessage(
        'Заполните обязательные поля на вкладке «Анализ крови».',
      );
      return false;
    }

    setState(() {
      _patientValidationErrors.clear();
      _bloodValidationErrors.clear();
      _isGenderMissing = false;
      _isDeseaseMissing = false;
      _isTreatmentMissing = false;
    });
    return true;
  }

  Set<CalcTextField> _findMissingPatientFields(AppState state) {
    return _collectEmptyFields({
      CalcTextField.surname: state.surname,
      CalcTextField.name: state.name,
      CalcTextField.patronymic: state.patronymic,
      CalcTextField.age: state.age,
      CalcTextField.diabetDuration: state.diabetDuration,
      CalcTextField.systolicBloodPressure: state.systolicBloodPressureLevel,
      CalcTextField.diastolicBloodPressure: state.diastolicBloodPressureLevel,
      CalcTextField.height: state.height,
      CalcTextField.weight: state.weight,
    });
  }

  Set<CalcTextField> _findMissingBloodFields(AppState state) {
    return _collectEmptyFields({
      CalcTextField.glucoseLevel: state.glucoseLevel,
      CalcTextField.hbA1cLevel: state.hbA1cLevel,
      CalcTextField.totalCholesterolLevel: state.totalCholesterolLevel,
      CalcTextField.ldlLevel: state.ldlLevel,
      CalcTextField.creatinineLevel: state.creatinineLevel,
      CalcTextField.totalProteinLevel: state.totalProteinLevel,
    });
  }

  Set<CalcTextField> _collectEmptyFields(
    Map<CalcTextField, String> fieldValues,
  ) {
    final missing = <CalcTextField>{};
    fieldValues.forEach((field, value) {
      if (value.trim().isEmpty) {
        missing.add(field);
      }
    });
    return missing;
  }

  void _showValidationMessage(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  String _interpretGfrValue(double gfr) {
    if (gfr >= 90) {
      return 'С1: Высокая или оптимальная';
    } else if (gfr >= 60) {
      return 'С2: Незначительно сниженная';
    } else if (gfr >= 45) {
      return 'С3а: Умеренно сниженная';
    } else if (gfr >= 30) {
      return 'С3б: Существенно сниженная';
    } else if (gfr >= 15) {
      return 'С4: Резко сниженная';
    }
    return 'С5: Терминальная почечная недостаточность';
  }

  double? _parseInput(String value) {
    final normalized = value.replaceAll(',', '.');
    return double.tryParse(normalized);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Расчет показателей'),
        bottom: TabBar(
          tabAlignment: TabAlignment.start,
          controller: tabController,
          isScrollable: true,
          tabs: [
            Tab(text: 'Данные пациента'),
            Tab(text: 'Анализ крови'),
            Tab(text: 'Микробиота'),
            Tab(text: 'Результаты'),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Сохранить',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _calculate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Рассчитать',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
      body: StoreConnector<AppState, _CalcFormViewModel>(
        converter: _CalcFormViewModel.fromStore,
        onDidChange: (previousVm, currentVm) {
          // Синхронизируем контроллеры при изменении состояния
          _syncControllersWithState();
        },
        builder: (context, vm) {
          return TabBarView(
            controller: tabController,
            children: [
              PatientInfoTab(
                surnameController: surnameController,
                nameController: nameController,
                patronymicController: patronymicController,
                genderController: genderController,
                deseaseController: deseaseController,
                diabetesTreatmentRegimensController:
                    diabetesTreatmentRegimensController,
                ageController: ageController,
                diabetController: diabetController,
                systolicBloodPressureLevelController:
                    systolicBloodPressureLevelController,
                diastolicBloodPressureLevelController:
                    diastolicBloodPressureLevelController,
                heightController: heightController,
                weightController: weightController,
                selectedGender: vm.selectedGender,
                selectedDesease: vm.selectedDesease,
                selectedTreatment: vm.selectedTreatment,
                onGenderChanged: _handleGenderChanged,
                hasLipidLoweringTherapy: vm.hasLipidLoweringTherapy,
                hasAntibacterialOrPrebioticMedication:
                    vm.hasAntibacterialOrPrebioticMedication,
                hasPolypharmacy: vm.hasPolypharmacy,
                hasSmoking: vm.hasSmoking,
                bmiIndex: vm.bmiIndex,
                onFieldChanged: _handleTextFieldChanged,
                onLipidLoweringTherapyChanged: vm.toggleLipidLoweringTherapy,
                onAntibacterialMedicationChanged:
                    vm.toggleAntibacterialMedication,
                onPolypharmacyChanged: vm.togglePolypharmacy,
                onSmokingChanged: vm.toggleSmoking,
                onDeseaseChanged: _handleDeseaseChanged,
                onTreatmentChanged: _handleTreatmentChanged,
                validationErrors: _patientValidationErrors,
                hasGenderError: _isGenderMissing,
                hasDeseaseError: _isDeseaseMissing,
                hasTreatmentError: _isTreatmentMissing,
              ),
              BloodAnalysisTab(
                glucoseLevelController: glucoseLevelController,
                hbA1cLevelController: hbA1cLevelController,
                totalCholesterolLevelController:
                    totalCholesterolLevelController,
                ldlLevelController: ldlLevelController,
                creatinineLevelController: creatinineLevelController,
                totalProteinLevelController: totalProteinLevelController,
                onCalculateGfr: _calculateGfr,
                gfrIndex: vm.gfrIndex,
                gfrInterpretation: vm.gfrInterpretation,
                onFieldChanged: _handleTextFieldChanged,
                validationErrors: _bloodValidationErrors,
              ),
              FloraCalculatorTab(
                fields: floraFields,
                onFieldChanged: _handleTextFieldChanged,
                onCalculatePrediction: _calculateFloraPrediction,
                prediction: vm.floraPrediction,
              ),
              ResultTab(state: vm.state),
            ],
          );
        },
      ),
    );
  }
}

class _CalcFormViewModel {
  final bool hasLipidLoweringTherapy;
  final bool hasAntibacterialOrPrebioticMedication;
  final bool hasPolypharmacy;
  final bool hasSmoking;
  final Gender? selectedGender;
  final Desease? selectedDesease;
  final DiabetesTreatmentRegimens? selectedTreatment;
  final String bmiIndex;
  final String gfrIndex;
  final String gfrInterpretation;
  final String floraPrediction;
  final AppState state;
  final ValueChanged<bool> toggleLipidLoweringTherapy;
  final ValueChanged<bool> toggleAntibacterialMedication;
  final ValueChanged<bool> togglePolypharmacy;
  final ValueChanged<bool> toggleSmoking;

  _CalcFormViewModel({
    required this.hasLipidLoweringTherapy,
    required this.hasAntibacterialOrPrebioticMedication,
    required this.hasPolypharmacy,
    required this.hasSmoking,
    required this.selectedGender,
    required this.selectedDesease,
    required this.selectedTreatment,
    required this.bmiIndex,
    required this.gfrIndex,
    required this.gfrInterpretation,
    required this.floraPrediction,
    required this.state,
    required this.toggleLipidLoweringTherapy,
    required this.toggleAntibacterialMedication,
    required this.togglePolypharmacy,
    required this.toggleSmoking,
  });

  static _CalcFormViewModel fromStore(Store<AppState> store) {
    return _CalcFormViewModel(
      hasLipidLoweringTherapy: store.state.hasLipidLoweringTherapy,
      hasAntibacterialOrPrebioticMedication:
          store.state.hasAntibacterialOrPrebioticMedication,
      hasPolypharmacy: store.state.hasPolypharmacy,
      hasSmoking: store.state.hasSmoking,
      selectedGender: store.state.gender,
      selectedDesease: store.state.desease,
      selectedTreatment: store.state.diabetesTreatmentRegimen,
      bmiIndex: store.state.bmiIndex,
      gfrIndex: store.state.gfrIndex,
      gfrInterpretation: store.state.gfrInterpretation,
      floraPrediction: store.state.floraPrediction,
      state: store.state,
      toggleLipidLoweringTherapy: (value) =>
          store.dispatch(ToggleLipidLoweringTherapyAction(value)),
      toggleAntibacterialMedication: (value) =>
          store.dispatch(ToggleAntibacterialMedicationAction(value)),
      togglePolypharmacy: (value) =>
          store.dispatch(TogglePolypharmacyAction(value)),
      toggleSmoking: (value) => store.dispatch(ToggleSmokingAction(value)),
    );
  }
}
