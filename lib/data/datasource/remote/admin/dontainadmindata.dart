import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class DonationData {
  final Crud crud;
  DonationData(this.crud);

  getAllDonations() async {
    var response = await crud.getData(AppLink.donationsforadmin);
    return response.fold((l) => l, (r) => r);
  }
}
