enum BmiStatus {
  underweight('Underweight'),
  normal('Normal'),
  overweight('Overweight'),
  obese('Obese');

  final String label;
  const BmiStatus(this.label);

  static BmiStatus fromBmi(double bmi) {
    if (bmi < 18.5) return BmiStatus.underweight;
    if (bmi < 25) return BmiStatus.normal;
    if (bmi < 30) return BmiStatus.overweight;
    return BmiStatus.obese;
  }
}
