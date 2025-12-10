import 'package:flutter/material.dart';

class GfrResultPanel extends StatelessWidget {
  final String gfrIndex;
  final String gfrInterpretation;

  const GfrResultPanel({
    super.key,
    required this.gfrIndex,
    required this.gfrInterpretation,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final borderColor = colorScheme.primary.withValues(alpha: 0.5);
    final headerColor = colorScheme.primary.withValues(alpha: 0.15);
    final valueColor = colorScheme.secondary.withValues(alpha: 0.12);
    final interpretationColor =
        colorScheme.tertiaryContainer.withValues(alpha: 0.18);
    final headerStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
          color: colorScheme.primary,
          fontWeight: FontWeight.w600,
        );
    final valueStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Colors.black,
          fontWeight: FontWeight.w600,
        );
    final interpretationStyle =
        Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: colorScheme.onTertiaryContainer,
              fontWeight: FontWeight.w600,
            );

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Table(
        columnWidths: const {0: FlexColumnWidth(1.2), 1: FlexColumnWidth(1.8)},
        border: TableBorder.all(color: borderColor, width: 1.2),
        children: [
          TableRow(
            decoration: BoxDecoration(color: headerColor),
            children: [
              _buildTableCell(
                'Показатель',
                headerStyle,
                const EdgeInsets.all(12),
              ),
              _buildTableCell(
                'Значение',
                headerStyle,
                const EdgeInsets.all(12),
              ),
            ],
          ),
          TableRow(
            decoration: BoxDecoration(color: valueColor),
            children: [
              _buildTableCell(
                'Скорость клубочковой фильтрации',
                Theme.of(context).textTheme.bodyMedium,
                const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
              _buildTableCell(
                gfrIndex,
                valueStyle,
                const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
            ],
          ),
          TableRow(
            decoration: BoxDecoration(color: interpretationColor),
            children: [
              _buildTableCell(
                'Интерпретация',
                Theme.of(context).textTheme.bodyMedium,
                const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
              _buildTableCell(
                gfrInterpretation,
                interpretationStyle,
                const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
            ],
          ),
        ],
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
      child: Text(text, style: style),
    );
  }
}

