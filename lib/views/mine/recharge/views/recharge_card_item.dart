import 'package:mitao_app/model/mine/vip_gold_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RechargeCardItem extends StatelessWidget {
  final VipGoldModel data;

  const RechargeCardItem({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    var bgImage = data.isSelected!
        ? 'assets/mine/icon_recharge_card_select.png'
        : 'assets/mine/icon_recharge_card_unselect.png';
    return Container(
      margin: EdgeInsets.only(top: 16.w),
      child: Stack(
        children: <Widget>[
          Container(
            width: 112.w,
            height: 85.w,
            // margin: EdgeInsets.only(top: 10.w),
            padding: EdgeInsets.only(top: 5.w),
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(bgImage),
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.low)),
            child: _buildChild(),
          ),
          if (data.freeGoldNum! > 0)
            Positioned(
                left: 0.w,
                top: 0.w,
                child: Container(
                  width: 75.w,
                  height: 18.w,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image:
                              AssetImage('assets/mine/icon_vip_give_gold.png'),
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.low)),
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: 10.w, top: 2.w, right: 10.w, bottom: 2.w),
                    child: Text(
                      '送${data.freeGoldNum}金币',
                      style: TextStyle(
                        color: COLOR.hexColor('#ffffff'),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )),
        ],
      ),
    );
  }

  Widget _buildChild() {
    return Column(
      children: <Widget>[
        SizedBox(height: 20.w),
        Text(
          '${data.goldNum}金币',
          style: TextStyle(
            color: COLOR.hexColor('#333333'),
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 5),
        Text(
          '¥${data.price!.toInt()}元',
          style: TextStyle(
            color: COLOR.hexColor('#DD001B'),
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
