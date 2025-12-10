import 'package:flutter/material.dart';
import 'package:medical_rec_app/const/enum.dart';
import 'package:medical_rec_app/store/app_state.dart';

class ResultTab extends StatelessWidget {
  final AppState state;

  const ResultTab({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final summary = _RiskCalculator(state).calculate();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _RiskSummaryCard(totalPoints: summary.totalPoints),
          if (summary.totalPoints >= 1 && summary.totalPoints <= 4) ...[
            const SizedBox(height: 16),
            _LowRiskRecommendationsExpansion(),
          ],
          if (summary.totalPoints >= 5) ...[
            const SizedBox(height: 16),
            _RecommendationsExpansion(),
          ],
          const SizedBox(height: 16),
          ...summary.sections.map(
            (section) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _RiskSectionExpansion(section: section),
            ),
          ),
        ],
      ),
    );
  }
}

class _RiskSummaryCard extends StatelessWidget {
  final int totalPoints;

  const _RiskSummaryCard({required this.totalPoints});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color badgeColor = totalPoints >= 8
        ? theme.colorScheme.errorContainer
        : theme.colorScheme.secondaryContainer;
    final Color badgeTextColor = totalPoints >= 8
        ? theme.colorScheme.onErrorContainer
        : theme.colorScheme.onSecondaryContainer;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Сумма баллов риска', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$totalPoints',
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: badgeTextColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'Чем выше значение, тем больше факторов риска выявлено.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskSectionExpansion extends StatefulWidget {
  final _RiskSectionData section;

  const _RiskSectionExpansion({required this.section});

  @override
  State<_RiskSectionExpansion> createState() => _RiskSectionExpansionState();
}

class _RiskSectionExpansionState extends State<_RiskSectionExpansion> {
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        widget.section.title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      initiallyExpanded: false,
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        ...widget.section.items.map((item) => _RiskItemTile(item: item)),
      ],
    );
  }
}

class _RiskItemTile extends StatelessWidget {
  final _RiskItemData item;

  const _RiskItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isTriggered = item.isTriggered;
    final bool hasData = item.hasData;
    late final Color iconColor;
    late final IconData iconData;

    if (!hasData) {
      iconColor = Colors.amber;
      iconData = Icons.help_outline;
    } else if (isTriggered) {
      iconColor = theme.colorScheme.error;
      iconData = Icons.warning_amber;
    } else {
      iconColor = theme.colorScheme.secondary;
      iconData = Icons.check_circle_outline;
    }

    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      leading: Icon(iconData, color: iconColor),
      title: Text(item.title),
      subtitle: item.valueLabel == null ? null : Text(item.valueLabel!),
    );
  }
}

class _RiskCalculator {
  const _RiskCalculator(this.state);

  final AppState state;

  _RiskSummary calculate() {
    final patientItems = _buildPatientItems();
    final bloodItems = _buildBloodItems();
    final microbiotaItems = _buildMicrobiotaItems();

    final totalPoints = [
      ...patientItems,
      ...bloodItems,
      ...microbiotaItems,
    ].where((item) => item.isTriggered).length;

    return _RiskSummary(
      totalPoints: totalPoints,
      sections: [
        _RiskSectionData(title: 'Данные пациента', items: patientItems),
        _RiskSectionData(title: 'Анализ крови', items: bloodItems),
        _RiskSectionData(title: 'Микробиота', items: microbiotaItems),
      ],
    );
  }

  List<_RiskItemData> _buildPatientItems() {
    final age = _safeParseDouble(state.age);
    final diabetDuration = _safeParseDouble(state.diabetDuration);
    final systolic = _safeParseDouble(state.systolicBloodPressureLevel);
    final diastolic = _safeParseDouble(state.diastolicBloodPressureLevel);
    final bmi = _resolveBmi();

    return [
      _RiskItemData(
        title: 'Возраст старше 60 лет',
        isTriggered: age != null && age > 60,
        valueLabel: age != null
            ? '${age.toStringAsFixed(0)} лет'
            : 'Нет данных о возрасте',
        hasData: age != null,
      ),
      _RiskItemData(
        title: 'Длительность течения сахарного диабета 2 типа более 3 лет',
        isTriggered: diabetDuration != null && diabetDuration > 3,
        valueLabel: diabetDuration != null
            ? '${diabetDuration.toStringAsFixed(0)} лет'
            : 'Нет данных о длительности',
        hasData: diabetDuration != null,
      ),
      _RiskItemData(
        title: 'Наличие любой соматической патологии',
        isTriggered: state.desease != null && state.desease != Desease.none,
        valueLabel: state.desease?.label ?? 'Не выбрано',
        hasData: state.desease != null,
      ),
      _RiskItemData(
        title: 'Использование любой из схем лечения сахарного диабета 2 типа',
        isTriggered:
            state.diabetesTreatmentRegimen != null &&
            state.diabetesTreatmentRegimen != DiabetesTreatmentRegimens.none,
        valueLabel: state.diabetesTreatmentRegimen?.label ?? 'Не выбрано',
        hasData: state.diabetesTreatmentRegimen != null,
      ),
      _RiskItemData(
        title: 'Наличие гиполипидемической терапии',
        isTriggered: state.hasLipidLoweringTherapy,
        valueLabel: state.hasLipidLoweringTherapy ? 'Да' : 'Нет',
      ),
      _RiskItemData(
        title: 'Прием антибактериальных и/или пробиотических препаратов 6 мес.',
        isTriggered: state.hasAntibacterialOrPrebioticMedication,
        valueLabel: state.hasAntibacterialOrPrebioticMedication ? 'Да' : 'Нет',
      ),
      _RiskItemData(
        title: 'Уровень систолического артериального давления ≥ 140 мм рт. ст.',
        isTriggered: systolic != null && systolic >= 140,
        valueLabel: systolic != null
            ? '${systolic.toStringAsFixed(0)} мм рт. ст.'
            : 'Нет данных',
        hasData: systolic != null,
      ),
      _RiskItemData(
        title: 'Уровень диастолического артериального давления ≥ 90 мм рт. ст.',
        isTriggered: diastolic != null && diastolic >= 90,
        valueLabel: diastolic != null
            ? '${diastolic.toStringAsFixed(0)} мм рт. ст.'
            : 'Нет данных',
        hasData: diastolic != null,
      ),
      _RiskItemData(
        title: 'Одновременный прием ≥ 5 лекарственных препаратов/БАДов',
        isTriggered: state.hasPolypharmacy,
        valueLabel: state.hasPolypharmacy ? 'Да' : 'Нет',
      ),
      _RiskItemData(
        title: 'Индекс массы тела ≥ 25 кг/м²',
        isTriggered: bmi != null && bmi >= 25,
        valueLabel: bmi != null
            ? '${bmi.toStringAsFixed(1)} кг/м²'
            : 'Нет данных',
        hasData: bmi != null,
      ),
      _RiskItemData(
        title: 'Наличие курения',
        isTriggered: state.hasSmoking,
        valueLabel: state.hasSmoking ? 'Да' : 'Нет',
      ),
    ];
  }

  List<_RiskItemData> _buildBloodItems() {
    final glucose = _safeParseDouble(state.glucoseLevel);
    final hbA1c = _safeParseDouble(state.hbA1cLevel);
    final totalChol = _safeParseDouble(state.totalCholesterolLevel);
    final ldl = _safeParseDouble(state.ldlLevel);
    final totalProtein = _safeParseDouble(state.totalProteinLevel);
    final gfr = _safeParseDouble(state.gfrIndex);

    return [
      _RiskItemData(
        title: 'Глюкоза ≥ 6,1 ммоль/л',
        isTriggered: glucose != null && glucose >= 6.1,
        valueLabel: _formatValue(glucose, unit: 'ммоль/л'),
        hasData: glucose != null,
      ),
      _RiskItemData(
        title: 'HbA1C ≥ 6,5%',
        isTriggered: hbA1c != null && hbA1c >= 6.5,
        valueLabel: _formatValue(hbA1c, unit: '%'),
        hasData: hbA1c != null,
      ),
      _RiskItemData(
        title: 'Общий холестерин ≥ 6 ммоль/л',
        isTriggered: totalChol != null && totalChol >= 6,
        valueLabel: _formatValue(totalChol, unit: 'ммоль/л'),
        hasData: totalChol != null,
      ),
      _RiskItemData(
        title: 'ЛПНП ≥ 2,6 ммоль/л',
        isTriggered: ldl != null && ldl >= 2.6,
        valueLabel: _formatValue(ldl, unit: 'ммоль/л'),
        hasData: ldl != null,
      ),
      _RiskItemData(
        title: 'Общий белок < 60 г/л',
        isTriggered: totalProtein != null && totalProtein < 60,
        valueLabel: _formatValue(totalProtein, unit: 'г/л'),
        hasData: totalProtein != null,
      ),
      _RiskItemData(
        title: 'СКФ < 90 мл/мин',
        isTriggered: gfr != null && gfr < 90,
        valueLabel: _formatValue(gfr, unit: 'мл/мин'),
        hasData: gfr != null,
      ),
    ];
  }

  List<_RiskItemData> _buildMicrobiotaItems() {
    final floraPrediction = _safeParseDouble(state.floraPrediction);
    return [
      _RiskItemData(
        title: 'Уровень прогноза ≥ 0,5',
        isTriggered: floraPrediction != null && floraPrediction >= 0.5,
        valueLabel: floraPrediction != null
            ? floraPrediction.toStringAsFixed(3)
            : 'Нет данных',
        hasData: floraPrediction != null,
      ),
    ];
  }

  double? _resolveBmi() {
    final bmiValue = _safeParseDouble(state.bmiIndex);
    if (bmiValue != null) {
      return bmiValue;
    }
    final height = _safeParseDouble(state.height);
    final weight = _safeParseDouble(state.weight);
    if (height == null || weight == null || height == 0) {
      return null;
    }
    return weight / (height * height);
  }
}

class _RiskSummary {
  final int totalPoints;
  final List<_RiskSectionData> sections;

  const _RiskSummary({required this.totalPoints, required this.sections});
}

class _RiskSectionData {
  final String title;
  final List<_RiskItemData> items;

  const _RiskSectionData({required this.title, required this.items});
}

class _RiskItemData {
  final String title;
  final bool isTriggered;
  final String? valueLabel;
  final bool hasData;

  const _RiskItemData({
    required this.title,
    required this.isTriggered,
    this.valueLabel,
    this.hasData = true,
  });
}

double? _safeParseDouble(String? raw) {
  if (raw == null) return null;
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return null;
  final normalized = trimmed.replaceAll(',', '.');
  final match = RegExp(r'-?\d+(\.\d+)?').firstMatch(normalized);
  if (match == null) return null;
  return double.tryParse(match.group(0)!);
}

String _formatValue(double? value, {required String unit}) {
  if (value == null) return 'Нет данных';
  final hasFraction = value % 1 != 0;
  final formatted = hasFraction
      ? value.toStringAsFixed(1)
      : value.toStringAsFixed(0);
  return '$formatted $unit';
}

class _RecommendationsExpansion extends StatefulWidget {
  const _RecommendationsExpansion();

  @override
  State<_RecommendationsExpansion> createState() =>
      _RecommendationsExpansionState();
}

class _RecommendationsExpansionState extends State<_RecommendationsExpansion> {
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        'Рекомендации',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      initiallyExpanded: false,
      childrenPadding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Продукты питания',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(padding: EdgeInsets.zero, child: _RecommendationsTable()),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Примечание: умеренное употребление алкоголя (не более 30 мг в день крепких напитков, 200 мг красного или белого вина и не более 350 мл пива во время приема пищи) является приемлемым, при условии, что уровень показателей липидного спектра не повышен, отсутствует гипертоническая болезнь и/или печеночная недостаточность',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontStyle: FontStyle.italic,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Рекомендации по рациону',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'В рационе питания необходимо придерживаться правила «тарелки». Помнить о регулярных приемах пищи маленькими порциями (5 – 6 раз/сутки):',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              ...[
                '50% рациона овощи и фрукты',
                '25% рациона белки',
                '25% рациона углеводы',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Молочные и кисло-молочные продукты',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Обязательным (при хорошей переносимости) является потребление молочных и кисло – молочных продуктов. Необходимо придерживаться следующих правил:',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Можно употреблять молочные продукты, но важно выбирать обезжиренные и нежирные варианты. Предпочтительны натуральный йогурт без сахара, кефир, творог до 5%, жирности, сыр с низкой жирностью',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Рекомендуемые продукты:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...[
                'Творог: нежирный (до 5%) или обезжиренный',
                'Кефир, ряженка, йогурт: натуральные, без сахара',
                'Молоко: обезжиренное или маложирное',
                'Сыр: твердые сорта с низкой жирностью (до 30%)',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Как употреблять:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Суточная норма: кефир или йогурт - до 1-2 стаканов (200-250мл), творог - 100-150г. в день',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Внимательно читайте состав: избегайте молочных продуктов с сахаром или сладкими наполнителями',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Рекомендации по питанию, образу жизни и сохранению здорового микробиоценоза',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Сокращение/исключение продуктов, негативно влияющих на воспалительный каскад:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...[
                'Простые углеводы, добавленный сахар, магазинные фруктовые соки, сладкие газированные напитки',
                'Сладкие молочные продукты: сладкие йогурты, сладкие творожки, мороженое',
                'Фаст фуд, транс-жиры',
                'Продукты с высоким гликемическим индексом',
                'Чрезмерное количество насыщенных жиров',
                'Полуфабрикаты, мясные колбасы, консервы',
                'Магазинная выпечка, сладости',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Нормы потребления сахара:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Количество сахара не должно превышает 5-10% от энергии всего рациона.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Норма потребляемого сахара в сутки:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              ...[
                '0-2 года - не рекомендуется',
                '2 года – 13 г',
                '3 года – 15 г',
                '4-6 лет – 19 г',
                '7-10 лет – 24 г',
                '10-18 лет (и взрослые) – 30 г',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 32, top: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Важно: Сахара, естественно присутствующие в продукте (молочные продукты, фрукты, сухофрукты и т.д.) - не попадают в это понятие, так как в составе находятся белки и клетчатка, замедляющая всасывание сахаров.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Поддержка микробиоты:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Клетчатка (пищевые волокна) способствуют росту пробиотических кишечных бактерий. Растительная клетчатка - это любимая еда для полезных бактерий. Клетчатки содержатся много в овощах, фруктах, бобовых, семенах, орехах, цельнозерновых. Соки и смузи содержат гораздо меньше клетчатки, поэтому лучше предпочтите им целые фрукты.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Включать в рацион пребиотики. Инулин в большом количестве содержится в корне цикорня, бананах, луке, спарже, чесноке, пшенице, луке-порее.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Включать в рацион резистентный (устойчивый) крахмал, который является основным субстратом для питания и роста полезных бактерий. В организме человека устойчивый крахмал не расщепляется до простых сахаров и не переваривается. Бактерии в процессе расщепления устойчивого крахмала вырабатывают короткоисчисленные жирные кислоты.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Источники резистентного крахмала: зеленые бананы, манго, бобовые, семена, зерновой хлеб, а также остывшие после приготовления продукты: рис, паста и картофель. Это связано с тем, что по мере нагревания и остывания структура крахмала меняется.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Рекомендации по физической активности',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Физическая активность улучшает чувствительность к инсулину и помогает контролировать уровень глюкозы в крови, но требует осторожности.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Важно выбирать умеренные аэробные нагрузки, такие как ходьба, плавание или езда на велосипеде, и начинать занятия после консультации с врачом, который поможет скорректировать дозу препаратов.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Основные противопоказания к занятиям:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...[
                'артериальное давление выше 140/90 мм рт. ст.',
                'учащённый пульс',
                'заболевания сердца',
                'заболевания почек',
                'тяжёлая форма ретинопатии (заболевание сетчатой оболочки глазного яблока)',
                'обширные трофические язвы',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RecommendationsTable extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final borderColor = colorScheme.primary.withValues(alpha: 0.5);
    final headerColor = colorScheme.primary.withValues(alpha: 0.15);
    final cellColor = colorScheme.surface;
    final headerStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
      color: colorScheme.primary,
      fontWeight: FontWeight.w600,
    );
    final cellStyle = Theme.of(context).textTheme.bodySmall;

    final recommendationsData = [
      _RecommendationRow(
        category: 'Злаки',
        preferred: 'Цельнозерновые',
        moderate:
            'Рафинированный хлеб, рис и макаронные изделия, печенье, кукурузные хлопья',
        rare: 'Пирожные, кексы, пирожки, круассаны',
      ),
      _RecommendationRow(
        category: 'Овощи',
        preferred: 'Сырые и обработанные овощи',
        moderate: 'Картофель',
        rare: 'Овощи, приготовленные с маслом или сливками',
      ),
      _RecommendationRow(
        category: 'Бобовые',
        preferred: 'Чечевица, фасоль, бобы, горох, нут, соя',
        moderate: '—',
        rare: '—',
      ),
      _RecommendationRow(
        category: 'Фрукты',
        preferred: 'Свежие и замороженные фрукты',
        moderate:
            'Сухофрукты, желе, варенье, консервированные фрукты, шербет, фруктовое мороженое, фруктовый сок',
        rare: '—',
      ),
      _RecommendationRow(
        category: 'Сладости и подсластители',
        preferred: 'Некалорийные подсластители',
        moderate: 'Сахароза, мед, шоколад, конфеты',
        rare: 'Мороженое, фруктоза, безалкогольные напитки',
      ),
      _RecommendationRow(
        category: 'Мясо и рыба',
        preferred: 'Постная и жирная рыба, мясо птицы без кожи',
        moderate:
            'Постная вырезка говядины, баранины, свинины или телятины, морепродукты, моллюски и ракообразные',
        rare:
            'Колбасы, салями, бекон, свиные ребрышки, хот-доги, мясные субпродукты',
      ),
      _RecommendationRow(
        category: 'Молочная пища и яйца',
        preferred: 'Обезжиренное молоко и йогурт',
        moderate:
            'Молоко, сыры со сниженным содержанием жира, другие молочные продукты, яйца',
        rare: 'Обычный сыр, сливки, цельное молоко и йогурт',
      ),
      _RecommendationRow(
        category: 'Приправы',
        preferred: 'Уксус, горчица, обезжиренные приправы',
        moderate:
            'Оливковое масло, нетропические растительные масла, мягкие маргарины, майонез, кетчуп',
        rare:
            'Трансжиры и твердые маргарины, пальмовое, кокосовое и сливочное масло, сало',
      ),
      _RecommendationRow(
        category: 'Орехи',
        preferred: '—',
        moderate: 'Все несоленые (кроме кокоса)',
        rare: 'Кокос',
      ),
      _RecommendationRow(
        category: 'Приготовление пищи',
        preferred: 'Гриль, пароварение',
        moderate: 'Обжаривание',
        rare: 'Жарка',
      ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 840),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Table(
            columnWidths: const {
              0: FixedColumnWidth(120),
              1: FixedColumnWidth(220),
              2: FixedColumnWidth(220),
              3: FixedColumnWidth(280),
            },
            border: TableBorder.all(color: borderColor, width: 1.2),
            children: [
              // Header row
              TableRow(
                decoration: BoxDecoration(color: headerColor),
                children: [
                  _buildTableCell(
                    'Категория',
                    headerStyle,
                    const EdgeInsets.all(12),
                  ),
                  _buildTableCell(
                    'Употреблять предпочтительно',
                    headerStyle,
                    const EdgeInsets.all(12),
                  ),
                  _buildTableCell(
                    'Употреблять умеренно',
                    headerStyle,
                    const EdgeInsets.all(12),
                  ),
                  _buildTableCell(
                    'Употреблять редко и в ограниченных количествах',
                    headerStyle,
                    const EdgeInsets.all(12),
                  ),
                ],
              ),
              // Data rows
              ...recommendationsData.map(
                (row) => TableRow(
                  decoration: BoxDecoration(color: cellColor),
                  children: [
                    _buildTableCell(
                      row.category,
                      cellStyle?.copyWith(fontWeight: FontWeight.w600),
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    _buildTableCell(
                      row.preferred,
                      cellStyle,
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    _buildTableCell(
                      row.moderate,
                      cellStyle,
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    _buildTableCell(
                      row.rare,
                      cellStyle,
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTableCell(
    String text,
    TextStyle? style,
    EdgeInsetsGeometry padding,
  ) {
    return Padding(
      padding: padding,
      child: Text(text, style: style, softWrap: true),
    );
  }
}

class _LowRiskRecommendationsExpansion extends StatefulWidget {
  const _LowRiskRecommendationsExpansion();

  @override
  State<_LowRiskRecommendationsExpansion> createState() =>
      _LowRiskRecommendationsExpansionState();
}

class _LowRiskRecommendationsExpansionState
    extends State<_LowRiskRecommendationsExpansion> {
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        'Рекомендации',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      initiallyExpanded: false,
      childrenPadding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Рекомендованные продукты',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: EdgeInsets.zero,
          child: _LowRiskRecommendationsTable(),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Рекомендовано:',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...[
                'Хлебобулочные изделия: пшеничный хлеб, слегка черствый или подсушенный, использовать муку высшего или 1-го и 2-го сорта. Булочки и пирожки из неедобного теста, пироги с вареной начинкой (рис, мясо, рыба, творог, джем, яйца).',
                'Вермишель и макароны из твердых сортов.',
                'Крупы: варить рассыпчатые каши на воде или с добавлением нежирного молока (менее 2,5% жирности) из любых круп.',
                'Первые блюда: супы на бульонах из мяса или с фрикадельками.',
                'Мясо: нежирное (курица, индейка, кролик), без сухожилий и кожи, отварное/запеченное.',
                'Рыба: нежирная, отварная, тушенная, запеченная.',
                'Овощи: вареные, тушеные или запеченные (брокколи, цветная капуста, тыква, кабачок).',
                'Из свежих овощей разрешены: огурцы, морковь, помидоры в небольшом количестве (1-2 раза в неделю), зелень (укроп/петрушка).',
                'Фрукты: компоты и кисели, муссы. Разрешено груши, яблоко (зеленое), персик/нектарин, клубника, банан, цитрусовые (1-2 раза в неделю).',
                'Кисломолочные продукты: яйца, продукты с низким содержанием процента жирности (менее 2,5%): творог, йогурт, кефир, сметана (1-2 раза в неделю жирностью 10-15%).',
                'Напитки: чай (зеленый, черный), фруктовые и овощные напитки и соки, разбавленные водой, какао или кофе с молоком, компоты.',
                'Рекомендовано добавление в рацион ферментированных продуктов (квашеная капуста, сыр твердых сортов, кисломолочные продукты).',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Ограничить в рационе:',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...[
                'Хлеб и крупы: свежий хлеб из любой муки.',
                'Супы: молочный, гороховый и фасолевый, пшеницей.',
                'Мясо и рыба: жирное, ограничить употребление баранины и свинины.',
                'Копченая и соленая рыба, консервы в маринаде.',
                'Овощи и фрукты: маринованные и соленые (огурцы, редька, лук, помидоры), а также грибы и чеснок.',
                'Молоко: продукты с высокой жирностью (более 2,5%), ограничить употребление жирной сметаны, сливок.',
                'Жир: говяжий, бараний, свиное сало.',
                'Острые приправы: перец, хрен, острые и жирные соусы (майонез), горчица.',
                'Напитки: газированные, чёрный кофе (более 3-х чашек в день), пиво, шампанское, квас.',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Рекомендации по питанию, образу жизни и сохранению здорового микробиоценоза',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Сокращение/исключение продуктов, негативно влияющих на воспалительный каскад:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...[
                'простые углеводы, добавленный сахар, магазинные фруктовые соки, сладкие газированные напитки',
                'сладкие молочные продукты: сладкие йогурты, сладкие творожки, мороженое',
                'фаст фуд, транс-жиры',
                'продукты с высоким гликемическим индексом',
                'чрезмерное количество насыщенных жиров',
                'полуфабрикаты, мясные колбасы, консервы',
                'магазинная выпечка, сладости',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Количество сахара не должно превышать 5-10% от энергии всего рациона.',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                'Норма потребляемого сахара в сутки:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              ...[
                '0-2 года - не рекомендуется',
                '2 года – 13 г',
                '3 года – 15 г',
                '4-6 лет – 19 г',
                '7-10 лет – 24 г',
                '10-18 лет (и взрослые) – 30 г',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Сахара, естественно присутствующие в продукте (молочные продукты, фрукты, сухофрукты и т.д.) - не попадают в это понятие, так как в составе находятся белки и клетчатки, замедляющая всасывание сахаров.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Клетчатка (пищевые волокна)',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...[
                'Способствуют росту пробиотических кишечных бактерий. Растительная клетчатка — это любимая еда для полезных бактерий.',
                'Клетчатки содержится много в овощах, фруктах, бобовых, семечках, орехах, цельнозерновых.',
                'Соки и смузи содержат гораздо меньше клетчатки, поэтому лучше предпочитайте им целые фрукты. Так ваш организм получит не только сахара, но и пищевые волокна.',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Включать в рацион пребиотики',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Инулин в большом количестве содержится в корне цикория, бананах, луке, спарже, чесноке, пшенице, луке-порее.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Включать в рацион резистентный (устойчивый) крахмал',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...[
                'Является основным субстратом для питания и роста полезных бактерий.',
                'В организме человека устойчивый крахмал не расщепляется до простых сахаров и не переваривается.',
                'Бактерии в процессе расщепления устойчивого крахмала вырабатывают короткоцепочечные жирные кислоты.',
                'Устойчивый крахмал содержится в зеленых бананах, манго, бобовых, семенах, зерновом хлебе, а также остывших после приготовления продуктах: рисе, пасте и картофеле. Это связано с тем, что по мере нагревания и остывания структура крахмала меняется.',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Рекомендации по физической активности',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.left,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Физическая активность улучшает чувствительность к инсулину и помогает контролировать уровень глюкозы в крови, но требует осторожности.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                    Expanded(
                      child: Text(
                        'Важно выбирать умеренные аэробные нагрузки, такие как ходьба, плавание или езда на велосипеде, и начинать занятия после консультации с врачом, который поможет скорректировать дозу препаратов.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Основные противопоказания к занятиям:',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...[
                'артериальное давление выше 140/90 мм рт. ст.;',
                'учащённый пульс;',
                'заболевания сердца;',
                'заболевания почек;',
                'тяжёлая форма ретинопатии (заболевание сетчатой оболочки глазного яблока);',
                'обширные трофические язвы.',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: Theme.of(context).textTheme.bodyMedium),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LowRiskRecommendationsTable extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final borderColor = colorScheme.primary.withValues(alpha: 0.5);
    final headerColor = colorScheme.primary.withValues(alpha: 0.15);
    final cellColor = colorScheme.surface;
    final headerStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
      color: colorScheme.primary,
      fontWeight: FontWeight.w600,
    );
    final cellStyle = Theme.of(context).textTheme.bodySmall;

    final recommendationsData = [
      _LowRiskRecommendationRow(category: 'Злаки', preferred: 'Цельнозерновые'),
      _LowRiskRecommendationRow(
        category: 'Овощи',
        preferred: 'Сырые и обработанные овощи',
      ),
      _LowRiskRecommendationRow(
        category: 'Бобовые',
        preferred: 'Чечевица, фасоль, бобы, горох, нут, соя',
      ),
      _LowRiskRecommendationRow(
        category: 'Фрукты',
        preferred: 'Свежие и замороженные фрукты',
      ),
      _LowRiskRecommendationRow(
        category: 'Сладости и подсластители',
        preferred: 'Некалорийные подсластители',
      ),
      _LowRiskRecommendationRow(
        category: 'Мясо и рыба',
        preferred: 'Постная и жирная рыба, мясо птицы без кожи',
      ),
      _LowRiskRecommendationRow(
        category: 'Молочная пища и яйца',
        preferred: 'Обезжиренное молоко и йогурт',
      ),
      _LowRiskRecommendationRow(
        category: 'Приправы',
        preferred: 'Уксус, горчица, обезжиренные приправы',
      ),
      _LowRiskRecommendationRow(category: 'Орехи', preferred: ''),
      _LowRiskRecommendationRow(
        category: 'Приготовление пищи',
        preferred: 'Гриль, пароварение',
      ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 500),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Table(
            columnWidths: const {
              0: FixedColumnWidth(180),
              1: FixedColumnWidth(320),
            },
            border: TableBorder.all(color: borderColor, width: 1.2),
            children: [
              // Header row
              TableRow(
                decoration: BoxDecoration(color: headerColor),
                children: [
                  _buildTableCell(
                    'Продукты',
                    headerStyle,
                    const EdgeInsets.all(12),
                  ),
                  _buildTableCell(
                    'Употреблять предпочтительно',
                    headerStyle,
                    const EdgeInsets.all(12),
                  ),
                ],
              ),
              // Data rows
              ...recommendationsData.map(
                (row) => TableRow(
                  decoration: BoxDecoration(color: cellColor),
                  children: [
                    _buildTableCell(
                      row.category,
                      cellStyle?.copyWith(fontWeight: FontWeight.w600),
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    _buildTableCell(
                      row.preferred,
                      cellStyle,
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTableCell(
    String text,
    TextStyle? style,
    EdgeInsetsGeometry padding,
  ) {
    return Padding(
      padding: padding,
      child: Text(text, style: style, softWrap: true),
    );
  }
}

class _LowRiskRecommendationRow {
  final String category;
  final String preferred;

  const _LowRiskRecommendationRow({
    required this.category,
    required this.preferred,
  });
}

class _RecommendationRow {
  final String category;
  final String preferred;
  final String moderate;
  final String rare;

  const _RecommendationRow({
    required this.category,
    required this.preferred,
    required this.moderate,
    required this.rare,
  });
}
