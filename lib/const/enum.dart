import 'package:flutter/material.dart';

typedef GenderEntry = DropdownMenuEntry<Gender>;

enum Gender {
  man('Мужской', 'man'),
  woman('Женский', 'woman');

  const Gender(this.label, this.value);
  final String label;
  final String value;

  static final List<GenderEntry> entries = List.unmodifiable(
    values.map<GenderEntry>(
      (Gender gender) => GenderEntry(value: gender, label: gender.label),
    ),
  );
}

typedef DeseaseEntry = DropdownMenuEntry<Desease>;

enum Desease {
  hearthDesease(
    'Заболевания сердечно-сосудистой системы (артериальная гипертензия, ишемическая болезнь сердца, нарушения ритма сердца, нарушения проводимости, хроническая сердечная недостаточность',
    'hearthDesease',
  ),
  stomachDesease(
    'Заболевания желудочно-кишечного тракта (воспалительные заболевания кишечника, ГЭРБ, воспалительные заболевания желудка, функциональные расстройства)',
    'stomachDesease',
  ),
  respiratoryDesease(
    'Заболевания дыхательной системы (бронхиальная астма, хроническая обструктивная болезнь легких)',
    'respiratoryDesease',
  ),
  musculoskeletalDesease(
    'Заболевания костно-мышечной системы (остеоартроз, ревматоидный артрит, остеопороз, подагрический артрит)',
    'musculoskeletalDesease',
  ),
  urinaryDesease(
    'Заболевания мочевыделительной системы (хронический пиелонефрит, хронический гломерулонефрит, хроническая болезнь почек)',
    'urinaryDesease',
  ),
  none('Нет другой соматической патологии', 'none');

  const Desease(this.label, this.value);

  final String label;
  final String value;

  static final List<DeseaseEntry> entries = List.unmodifiable(
    values.map<DeseaseEntry>(
      (Desease desease) => DropdownMenuEntry(
        value: desease,
        label: desease.label,
        style: MenuItemButton.styleFrom(padding: EdgeInsets.all(8)),
      ),
    ),
  );
}

typedef DiabetesTreatmentRegimensEntry =
    DropdownMenuEntry<DiabetesTreatmentRegimens>;

enum DiabetesTreatmentRegimens {
  firstScheme('Монотерапия бигуанидами (метформин)', 'firstScheme'),
  secondScheme(
    'Комбинированная терапия: бигуаниды (метформин)+идпп4/гпп1',
    'secondScheme',
  ),
  thirdScheme(
    'Комбинированная терапия: бигуаниды (метформин)+препараты сульфонилмочевины',
    'thirdScheme',
  ),
  forthScheme(
    'Комбинированная терапия: бигуаниды (метформин)+дапаглифлозин',
    'forthScheme',
  ),
  fifthScheme('Использование препаратов инсулинового ряда', 'fifthScheme'),
  none('Не использую ничего из вышеперечисленных препаратов', 'none');

  const DiabetesTreatmentRegimens(this.label, this.value);

  final String label;
  final String value;

  static final List<DiabetesTreatmentRegimensEntry> entries =
      List.unmodifiable(
        values.map<DiabetesTreatmentRegimensEntry>(
          (DiabetesTreatmentRegimens regiment) => DropdownMenuEntry(
            value: regiment,
            label: regiment.label,
            style: MenuItemButton.styleFrom(padding: EdgeInsets.all(8)),
          ),
        ),
      );
}