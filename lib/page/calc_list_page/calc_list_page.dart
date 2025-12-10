import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:medical_rec_app/page/calc_form_page/calc_form_page.dart';
import 'package:medical_rec_app/const/enum.dart';
import 'package:medical_rec_app/store/actions.dart';
import 'package:medical_rec_app/store/app_state.dart';
import 'package:medical_rec_app/store/patient.dart';
import 'package:redux/redux.dart';

class CalcListPage extends StatelessWidget {
  const CalcListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, _CalcListViewModel>(
      converter: _CalcListViewModel.fromStore,
      builder: (context, vm) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Пациенты'),
          ),
          bottomNavigationBar: SafeArea(
            minimum: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => vm.onCreateNewPatient(context),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  'Добавить',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
          body: vm.patients.isEmpty
              ? const Center(
                  child: Text(
                    'Нет пациентов',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    final patient = vm.patients[index];
                    return _PatientCard(
                      patient: patient,
                      onTap: () => vm.onPatientTap(context, patient),
                      onDelete: () => vm.onDeletePatient(context, patient),
                    );
                  },
                  separatorBuilder: (context, _) => const SizedBox(height: 12),
                  itemCount: vm.patients.length,
                ),
        );
      },
    );
  }
}

class _PatientCard extends StatelessWidget {
  final PatientInfo patient;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _PatientCard({
    required this.patient,
    required this.onTap,
    required this.onDelete,
  });

  String get _fullName {
    final parts = <String>[];
    if (patient.surname.isNotEmpty) parts.add(patient.surname);
    if (patient.name.isNotEmpty) parts.add(patient.name);
    if (patient.patronymic.isNotEmpty) parts.add(patient.patronymic);
    return parts.isEmpty ? 'Без имени' : parts.join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            spreadRadius: 0,
            offset: Offset.zero,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  child: Icon(Icons.person_outline, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _fullName,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _buildSubtitle(),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.blueGrey),
                  onPressed: onDelete,
                  tooltip: 'Удалить',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _buildSubtitle() {
    final parts = <String>[];
    if (patient.gender != null) {
      parts.add(_genderLabel(patient.gender!));
    }
    if (patient.age.isNotEmpty) {
      parts.add('${patient.age} лет');
    }
    return parts.isEmpty ? 'Нет данных' : parts.join(', ');
  }

  static String _genderLabel(Gender gender) {
    switch (gender) {
      case Gender.man:
        return 'Мужчина';
      case Gender.woman:
        return 'Женщина';
    }
  }
}

class _CalcListViewModel {
  final List<PatientInfo> patients;
  final Function(BuildContext) onCreateNewPatient;
  final Function(BuildContext, PatientInfo) onPatientTap;
  final Function(BuildContext, PatientInfo) onDeletePatient;

  _CalcListViewModel({
    required this.patients,
    required this.onCreateNewPatient,
    required this.onPatientTap,
    required this.onDeletePatient,
  });

  static _CalcListViewModel fromStore(Store<AppState> store) {
    return _CalcListViewModel(
      patients: store.state.patients,
      onCreateNewPatient: (context) {
        store.dispatch(CreateNewPatientAction());
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const CalcFormPage(),
          ),
        );
      },
      onPatientTap: (context, patient) {
        store.dispatch(LoadPatientAction(patient));
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const CalcFormPage(),
          ),
        );
      },
      onDeletePatient: (context, patient) async {
        // Формируем полное имя для диалога
        final nameParts = <String>[];
        if (patient.surname.isNotEmpty) nameParts.add(patient.surname);
        if (patient.name.isNotEmpty) nameParts.add(patient.name);
        if (patient.patronymic.isNotEmpty) nameParts.add(patient.patronymic);
        final fullName = nameParts.isEmpty ? 'Без имени' : nameParts.join(' ');

        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Удаление пациента'),
            content: Text(
              'Вы уверены, что хотите удалить пациента "$fullName"? Это действие нельзя отменить.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Отмена'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red,
                ),
                child: const Text('Удалить'),
              ),
            ],
          ),
        );

        if (confirmed == true) {
          store.dispatch(DeletePatientAction(patient.id));
        }
      },
    );
  }
}