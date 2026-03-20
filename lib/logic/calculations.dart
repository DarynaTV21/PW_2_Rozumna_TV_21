import 'dart:math';

class Calculations {
  static double round(double val, int decimals) {
    return double.parse(val.toStringAsFixed(decimals));
  }

  static String calculate({
    required double masaVug,
    required double masaMaz,
    required double masaGas,
  }) {
    double lowHeatVug = 20.47;
    double lowHeatMaz = 39.48;
    double lowHeatGas = 33.08;

    double masaContVug = 25.2;
    double masaContMaz = 0.15;

    double masaContSubstancesVug = 1.5;
    double masaContSubstancesMaz = 0.0;

    double efficiencyCleaning = 0.985;

    double fractionVug = 0.8;
    double fractionMaz = 1.0;

    // Вугілля
    double emvug = (pow(10, 6) / lowHeatVug) *
        fractionVug *
        (masaContVug / (100 - masaContSubstancesVug)) *
        (1 - efficiencyCleaning);

    double vukvug = pow(10, -6) * emvug * lowHeatVug * masaVug;

    // Мазут
    double emmaz = (pow(10, 6) / lowHeatMaz) *
        fractionMaz *
        (masaContMaz / (100 - masaContSubstancesMaz)) *
        (1 - efficiencyCleaning);

    double vukmaz = pow(10, -6) * emmaz * lowHeatMaz * masaMaz;

    // Газ
    double emgaz = 0.0;
    double vukgaz = pow(10, -6) * emgaz * lowHeatGas * masaGas;

    return '''
Вугілля:
Показник емісії твердих частинок при спалюванні вугілля становитиме = ${round(emvug, 3)} г/ГДж
Валовий викид при спалюванні вугілля становитиме = ${round(vukvug, 3)} т

Мазут:
Показник емісії твердих частинок при спалюванні мазуту становитиме = ${round(emmaz, 3)} г/ГДж
Валовий викид при спалюванні мазуту становитиме = ${round(vukmaz, 3)} т

Газ:
Показник емісії твердих частинок при спалюванні природного газу становитиме = ${round(emgaz, 3)} г/ГДж
Валовий викид при спалюванні природного газу становитиме = ${round(vukgaz, 3)} т
''';
  }
}