class DonationModel {
  int? id;
  String type;
  String amount;
  String donationDate;
  String? depositAddress;
  String? bloodType;
  String? paymentMethod;
  String? cryptoCurrency;

  DonationModel({
    this.id,
    required this.type,
    required this.amount,
    required this.donationDate,
    this.depositAddress,
    this.bloodType,
    this.paymentMethod,
    this.cryptoCurrency,
  });

  factory DonationModel.fromJson(Map<String, dynamic> json) {
    return DonationModel(
      id: json['id'],
      type: json['type'],
      amount: json['amount'].toString(),
      donationDate: json['donation_date'],
      depositAddress: json['deposit_address'],
      bloodType: json['blood_type'],
      paymentMethod: json['payment_method'],
      cryptoCurrency: json['crypto_currency'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "amount": amount,
      "donation_date": donationDate,
      "deposit_address": depositAddress,
      "blood_type": bloodType,
      "payment_method": paymentMethod,
      "crypto_currency": cryptoCurrency,
    };
  }
}
