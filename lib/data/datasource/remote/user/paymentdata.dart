import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class PaymentData {
  Crud crud = Crud();

  Future<dynamic> confirmPayment({
    required String processNumber,
    required String processType,
    required String amount,
  }) async {
    var response = await crud.postData(AppLink.chargeorder, {
      "process_number": processNumber,
      "process_type": processType,
      "amount": amount,
    });

    return response.fold((l) => l, (r) => r);
  }
}
