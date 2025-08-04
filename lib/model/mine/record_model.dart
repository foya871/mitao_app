import 'package:json2dart_safe/json2dart.dart';

class RecordModel {
  double? amount;
  String? createdAt;
  int? mark; //1-收入,2-支出
  String? nikeName;
  String? title;
  String? tradeNo; //交易订单号
  int? userId;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('amount', amount)
      ..put('createdAt', createdAt)
      ..put('mark', mark)
      ..put('nikeName', nikeName)
      ..put('title', title)
      ..put('tradeNo', tradeNo)
      ..put('userId', userId);
  }

  RecordModel.fromJson(Map<String, dynamic> json) {
    amount = json.asDouble('amount');
    createdAt = json.asString('createdAt');
    mark = json.asInt('mark');
    nikeName = json.asString('nikeName');
    title = json.asString('title');
    tradeNo = json.asString('tradeNo');
    userId = json.asInt('userId');
  }

  dynamic toBean(Map<String, dynamic> json) => RecordModel.fromJson(json);
}
