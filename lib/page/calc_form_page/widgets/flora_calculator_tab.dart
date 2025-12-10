import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../store/form_fields.dart';

class FloraFieldData {
  final String floraCode;
  final String description;
  final CalcTextField field;
  final TextEditingController controller;

  FloraFieldData({
    required this.floraCode,
    required this.description,
    required this.field,
    required this.controller,
  });
}

class FloraCalculatorTab extends StatelessWidget {
  final List<FloraFieldData> fields;
  final void Function(CalcTextField field, String value) onFieldChanged;
  final VoidCallback onCalculatePrediction;
  final String prediction;

  const FloraCalculatorTab({
    super.key,
    required this.fields,
    required this.onFieldChanged,
    required this.onCalculatePrediction,
    required this.prediction,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          ...fields.map(
            (field) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _FloraInputTile(
                data: field,
                onFieldChanged: onFieldChanged,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.green.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber,
                  color: Colors.green,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'При результате 0,5 и более - переход на комбинированную терапию, если менее 0,5 - рекомендована монотерапия для пациентов с сахарным диабетом 2 типа (обязательна консультация специалиста)',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Прогноз достижения целевых лабораторных показателей: '
              '$prediction',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onCalculatePrediction,
              icon: const Icon(Icons.analytics_outlined),
              label: const Text('Рассчитать прогноз'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloraInputTile extends StatelessWidget {
  final FloraFieldData data;
  final void Function(CalcTextField field, String value) onFieldChanged;

  const _FloraInputTile({
    required this.data,
    required this.onFieldChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: data.controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
        PercentageRangeFormatter(),
      ],
      onChanged: (value) => onFieldChanged(data.field, value),
      decoration: InputDecoration(
        labelText: data.description,
        suffixText: '%',
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
    );
  }
}

class PercentageRangeFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text;
    if (raw.isEmpty) {
      return newValue;
    }

    final normalized = raw.replaceAll(',', '.');
    final value = double.tryParse(normalized);
    if (value == null || value < 0 || value > 100) {
      return oldValue;
    }

    return newValue;
  }
}


