import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class ReverseMealData {
  final Crud crud;

  ReverseMealData(this.crud);

  // Fetch the meal reservations list from the server
  Future<dynamic> getReservations() async {
    var response = await crud.getData(AppLink.mealreversations);
    return response.fold((l) => l, (r) => r);
  }



   Future<dynamic> getReservationsByType(String revType) async {
    var response = await crud.postData(AppLink.reversationbytype, {"rev_type": revType});
    return response.fold((l) => l, (r) => r);
  }



}
