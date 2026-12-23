class SimpleInterestModel {
  const SimpleInterestModel({
    required this.principal,
    required this.rate,
    required this.time,
  });

  final double principal;
  final double rate;
  final double time;

  double get interest => principal * rate * time / 100;
}
