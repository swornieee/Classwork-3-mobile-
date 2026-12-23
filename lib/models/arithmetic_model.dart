class ArithmeticModel {
  const ArithmeticModel({
    required this.firstNumber,
    required this.secondNumber,
    required this.operation,
  });

  final double firstNumber;
  final double secondNumber;
  final String operation;

  double calculate() {
    return switch (operation) {
      '+' => firstNumber + secondNumber,
      '-' => firstNumber - secondNumber,
      '*' => firstNumber * secondNumber,
      '/' => firstNumber / secondNumber,
      _ => throw ArgumentError.value(operation, 'operation'),
    };
  }
}
