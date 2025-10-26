class DonationModel {
  final int id;
  final int userId;
  final String type;
  final String amount;
  final String? paymentMethod;
  final String? cryptoCurrency;
  final String? depositAddress;
  final String? bloodType;
  final String donationDate;
  final Map<String, dynamic> user;

  DonationModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    this.paymentMethod,
    this.cryptoCurrency,
    this.depositAddress,
    this.bloodType,
    required this.donationDate,
    required this.user,
  });

  factory DonationModel.fromJson(Map<String, dynamic> json) {
    return DonationModel(
      id: json['id'],
      userId: json['user_id'],
      type: json['type'],
      amount: json['amount'],
      paymentMethod: json['payment_method'],
      cryptoCurrency: json['crypto_currency'],
      depositAddress: json['deposit_address'],
      bloodType: json['blood_type'],
      donationDate: json['donation_date'],
      user: json['user'] ?? {},
    );
  }
}
