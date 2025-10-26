import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/checkinternet.dart';
import 'package:red_crescent/core/services/services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Crud {

  MyServices myServices=Get.find();
  Future<Either<Statusrequest, Map>> postData(String linkurl, var data) async { //the data type was List,i make it var,because when i update all students grades use list of list
    try {
      if (await checkInternet()) {
        print("📢 Sending Request to: $linkurl");
        print("📩 Data: $data");

 Map<String, String> headers = {
    "Content-Type": "application/json",
  };

  String? token = myServices.sharedPreferences.getString("token");
  headers["Authorization"] = "Bearer $token";

   var response = await http.post(
    Uri.parse(linkurl),
    headers: headers,
    body: jsonEncode(data),
  );



        print("📥 Response Status: ${response.statusCode}");
        print("📥 Response Body: ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return Right(jsonDecode(response.body));
        } else if (response.statusCode == 422) {
          return Right(jsonDecode(response.body)); // Handle validation errors
        } else if (response.statusCode == 404) {
          return const Left(Statusrequest.serverfailure);
        } else {
          return const Left(Statusrequest.serverException);
        }
      } else {
        return const Left(Statusrequest.offlinefailure);
      }
    } catch (e) {
      print("❌ Error: $e");
      return const Left(Statusrequest.serverException);
    }
  }

/////////////get data type/////////

 Future<Either<Statusrequest, Map>> getData(String linkurl) async {
    try {
      if (await checkInternet()) {
        print("📢 Sending Request to: $linkurl");
      //  print("📩 Data: $data");

 Map<String, String> headers = {
    "Content-Type": "application/json",
  };

  String? token = myServices.sharedPreferences.getString("token");
  headers["Authorization"] = "Bearer $token";

   var response = await http.get(
    Uri.parse(linkurl),
    headers: headers,
  //  body: jsonEncode(data),
  );



        print("📥 Response Status: ${response.statusCode}");
        print("📥 Response Body: ${response.body}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          return Right(jsonDecode(response.body));
        } else if (response.statusCode == 422) {
          return Right(jsonDecode(response.body)); // Handle validation errors
        } else if (response.statusCode == 404) {
          return const Left(Statusrequest.serverfailure);
        } else {
          return const Left(Statusrequest.serverException);
        }
      } else {
        return const Left(Statusrequest.offlinefailure);
      }
    } catch (e) {
      print("❌ Error: $e");
      return const Left(Statusrequest.serverException);
    }
  }










//this for add the image: 








Future<Either<Statusrequest, Map>> postDataWithImages(
    String linkurl, Map<String, dynamic> data, List<String> imagePaths) async {
  try {
    if (await checkInternet()) {
      print("📢 Sending Multipart Request to: $linkurl");
      print("📩 Data: $data");
      print("📩 Images: $imagePaths");

      String? token = myServices.sharedPreferences.getString("token");

      var uri = Uri.parse(linkurl);
      var request = http.MultipartRequest('POST', uri);

      // إضافة التوكن للـ headers
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      // إضافة الحقول النصية
      data.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      // إضافة الصور فقط إذا كانت موجودة فعليًا (ملفات محلية)
      for (int i = 0; i < imagePaths.length; i++) {
        var path = imagePaths[i];
        if (path.startsWith('/') && File(path).existsSync()) {
          request.files.add(await http.MultipartFile.fromPath('images[$i]', path));
        }
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      print("📥 Response Status: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Right(jsonDecode(response.body));
      } else if (response.statusCode == 422) {
        return Right(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        return const Left(Statusrequest.serverfailure);
      } else {
        return const Left(Statusrequest.serverException);
      }
    } else {
      return const Left(Statusrequest.offlinefailure);
    }
  } catch (e) {
    print("❌ Error: $e");
    return const Left(Statusrequest.serverException);
  }
}




}
