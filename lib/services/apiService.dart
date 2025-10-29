import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:luminarapijune25/models/User.dart';
import 'package:logger/logger.dart';
import 'package:luminarapijune25/models/productsall/Data.dart';
import 'package:luminarapijune25/models/productsall/RespProductsall.dart';
import 'package:luminarapijune25/services/userservice.dart';

class ApiService {
  final String baseurl = "https://freeapi.luminartechnohub.com";
  final logger = Logger();
  UserService userService=UserService();
  Future<User?> login({required String email, required String password}) async {
    Uri url = Uri.parse("$baseurl/login");
    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
    };
    var body = jsonEncode({"email": "$email", "password": "$password"});
    logger.i("$baseurl/login");
    logger.i("hedders::$headers");
    logger.i("body::$body");
    try {
      final response = await http.post(url, headers: headers, body: body);
      logger.i("${response.statusCode}");
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var user = await User.fromJson(json);
        return user;
      }
    } catch (e) {
      logger.e("$e");
    }
  }

  Future<bool?> register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String pincode,
    required String place,
  }) async {
    Uri url = Uri.parse("$baseurl/registration/");
    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
    };
    var body = jsonEncode({
      "name": "$name",
      "phone": phone,
      "place": "$place",
      "pincode": pincode,
      "email": "$email",
      "password": "$password",
    });
    logger.i("$baseurl/registration/");
    logger.i("hedders::$headers");
    logger.i("body::$body");
    try {
      final response = await http.post(url, headers: headers, body: body);
      logger.i("${response.body}");
      if (response.statusCode == 200) {
        return true;
      }
      return false;
    } catch (e) {
      logger.e("$e");
      return false;
    }
  }

  //getallproducts
  Future<List<Data>?> getproducts(String token) async {
    Uri url = Uri.parse("$baseurl/products-all/");
    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    logger.i("hedders::$headers");
    logger.i("url::$baseurl/products-all/");
    try {
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var resp = RespProductsall.fromJson(json);
        return resp.data;
      }
    } catch (e) {
      print("EX:::::::::::::::$e");
    }
  }

  Future<bool?> addproduct({
    required String name,
    required String description,
    required String price,
    required String stock,
    required String category,
    File? image}) async {
    var key=await userService.getAccessToken();
    logger.i("key:::::::::::::::::::$key");
    Uri url = Uri.parse("$baseurl/product-create/");
    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${key}",
    };
    var request=http.MultipartRequest('POST',url);

    request.headers.addAll(headers);

    request.fields['name']=name;
    request.fields['description']=description;
    request.fields['price']=price;
    request.fields['stock']=stock;
    request.fields['category']=category;
     print("paHH${image!.path}");
    if(image!=null && await image.exists()){
      request.files.add(
        await http.MultipartFile.fromPath('image', image.path,filename: image.path.split('/').last)
      );
    }
   try{
      logger.i(request.headers);
      logger.i(request.fields);
      logger.i(request.files);
      logger.i(request.url);
       var streamresponse=await request.send();

       if(streamresponse.statusCode==200 || streamresponse.statusCode==201){
         logger.i("succsss");
           var response=await  http.Response.fromStream(streamresponse);
         return true;
       }

   }catch(e){
      logger.e("Error:::::::::::::$e");
      return false;
   }

  }
}
