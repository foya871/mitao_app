import 'package:json2dart_safe/json2dart.dart';

class VipPrivilegeModel {
  String? desc;
  String? icon;

  VipPrivilegeModel({this.desc, this.icon});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('desc', desc)
      ..put('icon', icon);
  }

  VipPrivilegeModel.fromJson(Map<String, dynamic> json) {
    desc = json.asString('desc');
    icon = json.asString('icon');
  }

  static dynamic toBean(dynamic json) => VipPrivilegeModel.fromJson(json);
}
