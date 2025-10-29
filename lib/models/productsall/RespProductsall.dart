import 'Data.dart';
import 'dart:convert';

RespProductsall respProductsallFromJson(String str) => RespProductsall.fromJson(json.decode(str));
String respProductsallToJson(RespProductsall data) => json.encode(data.toJson());
class RespProductsall {
  RespProductsall({
      this.msg, 
      this.data,});

  RespProductsall.fromJson(dynamic json) {
    msg = json['Msg'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Data.fromJson(v));
      });
    }
  }
  String? msg;
  List<Data>? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Msg'] = msg;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}