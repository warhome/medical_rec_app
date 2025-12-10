import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'gfr_result_panel.dart';
import '../../../store/form_fields.dart';

class BloodAnalysisTab extends StatelessWidget {
  final TextEditingController glucoseLevelController;
  final TextEditingController hbA1cLevelController;
  final TextEditingController totalCholesterolLevelController;
  final TextEditingController ldlLevelController;
  final TextEditingController creatinineLevelController;
  final TextEditingController totalProteinLevelController;
  final VoidCallback onCalculateGfr;
  final String gfrIndex;
  final String gfrInterpretation;
  final void Function(CalcTextField field, String value) onFieldChanged;
  final Set<CalcTextField> validationErrors;

  const BloodAnalysisTab({
    super.key,
    required this.glucoseLevelController,
    required this.hbA1cLevelController,
    required this.totalCholesterolLevelController,
    required this.ldlLevelController,
    required this.creatinineLevelController,
    required this.totalProteinLevelController,
    required this.onCalculateGfr,
    required this.gfrIndex,
    required this.gfrInterpretation,
    required this.onFieldChanged,
    required this.validationErrors,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTextField(
              controller: glucoseLevelController,
              labelText: 'Уровень глюкозы (ммоль/л)',
              field: CalcTextField.glucoseLevel,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: hbA1cLevelController,
              labelText: 'Уровень гликированного гемоглобина (HbA1C), (%)',
              field: CalcTextField.hbA1cLevel,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: totalCholesterolLevelController,
              labelText: 'Уровень общего холестерина (ммоль/л)',
              field: CalcTextField.totalCholesterolLevel,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: ldlLevelController,
              labelText:
                  'Уровень липопротеидов низкой плотности (ХС ЛПНП), (ммоль/л)',
              field: CalcTextField.ldlLevel,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: creatinineLevelController,
              labelText: 'Уровень креатинина (мкмоль/л)',
              field: CalcTextField.creatinineLevel,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: totalProteinLevelController,
              labelText: 'Уровень общего белка (г/л)',
              field: CalcTextField.totalProteinLevel,
            ),
            const SizedBox(height: 12),
            GfrResultPanel(
              gfrIndex: gfrIndex,
              gfrInterpretation: gfrInterpretation,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onCalculateGfr,
                icon: const Icon(Icons.monitor_heart),
                label: const Text('Рассчитать'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required CalcTextField field,
  }) {
    return TextField(
      controller: controller,
      onChanged: (value) => onFieldChanged(field, value),
      decoration: InputDecoration(
        labelText: labelText,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        errorText: validationErrors.contains(field) ? 'Обязательное поле' : null,
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
    );
  }
}
