import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/admin/receiving_points_data.dart';
import 'package:red_crescent/data/model/admin/receiving_point_model.dart';

class ReceivingPointsController extends GetxController {
  ReceivingPointsData data;
  ReceivingPointsController(this.data);

  List<ReceivingPointModel> points = [];
  Statusrequest statusRequest = Statusrequest.none;

  getPoints() async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.getData();
    
   
      points = (response['data'] as List)
          .map((e) => ReceivingPointModel.fromJson(e))
          .toList();
    
 statusRequest = Statusrequest.success;
    update();
  }

  addPoint(Map<String, dynamic> pointData) async {
     statusRequest = Statusrequest.loading;
    update();
    var response = await data.addData(pointData);
         await getPoints();
          statusRequest = Statusrequest.success;
    update();
  }

  updatePoint(int id, Map<String, dynamic> pointData) async {
     statusRequest = Statusrequest.loading;
    update();
    var response = await data.updateData(id, pointData);
    await getPoints();
     statusRequest = Statusrequest.success;
    update();
  }

  deletePoint(int id) async {
     statusRequest = Statusrequest.loading;
    update();
    var response = await data.deleteData(id);
   await getPoints();
    statusRequest = Statusrequest.success;
    update();
  }

  @override
  void onInit() {
    getPoints();
    super.onInit();
  }
}
