class Medicine {
  String name;
  String quantity;
  String refillThreshold;
  List<String> days;
  List<String> times;
  String caregiver;
  String email;
  List<bool> takenStatus;
  String expiryDate;

  Medicine({
    required this.name,
    required this.quantity,
    required this.refillThreshold,
    required this.days,
    required this.times,
    required this.caregiver,
    required this.email,
    required this.takenStatus,
    required this.expiryDate,
  });
}