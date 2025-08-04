import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/views/mine/vip/controllers/vip_page_controller.dart';
import '../../../utils/color.dart';
import 'controller/mine_index_controller.dart';

///积分兑换
class PointsRedemption extends StatefulWidget {
  final VipPageController pageController;

  const PointsRedemption(this.pageController, {super.key});

  @override
  State<StatefulWidget> createState() => _PointsRedemption();
}

class _PointsRedemption extends State<PointsRedemption> {
  @override
  void dispose() {
    Get.delete<VipPageController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10.w, left: 30.w, right: 30.w),
      width: double.maxFinite,
      height: 160.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Flex(
            direction: Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Flex(
                  direction: Axis.horizontal,
                  children: [
                    Text(
                      '积分兑换VIP',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      "当前积分：${widget.pageController.exchangeIntegral.integral}",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: COLOR.hexColor('#666666'),
                      ),
                    ),
                  ],
                ),
              ),
              ButtonWithImage(widget.pageController),
            ],
          ),
          const Padding(padding: EdgeInsets.only(top: 15)),
          Expanded(child: SiginInfoData(widget.pageController)),
        ],
      ),
    );
  }
}

class ButtonWithImage extends StatelessWidget {
  final VipPageController indexcontroller;

  const ButtonWithImage(this.indexcontroller, {super.key});

  @override
  Widget build(BuildContext context) {
    void onClick() {
      Get.toNamed(Routes.welfare);
    }

    return InkWell(
      onTap: () => onClick(),
      child: Image(
        image: const AssetImage('assets/mine/img_vip_earn_points.png'),
        width: 78.w,
        height: 30.w,
      ),
    );
  }
}

class SiginInfoData extends StatelessWidget {
  final VipPageController pagecontroller;

  const SiginInfoData(this.pagecontroller, {super.key});

  @override
  Widget build(BuildContext context) {
    void onItemClick(int prizeId) {
      pagecontroller.postExchange(prizeId);
    }

    return Container(
      width: double.maxFinite,
      height: 100.w,
      child: CustomScrollView(
        scrollDirection: Axis.horizontal,
        slivers: <Widget>[
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return InkWell(
                  onTap: () => onItemClick(pagecontroller
                      .exchangeIntegral.prizeList![index].prizeId!),
                  child: _buildImgText(pagecontroller, index),
                );
              },
              childCount: pagecontroller.exchangeIntegral.prizeList?.length,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImgText(VipPageController controller, int index) {
    return Container(
      width: 106.w,
      height: 79.w,
      margin: EdgeInsets.only(right: 10.w),
      child: Stack(
        children: [
          Image.asset(
            'assets/mine/img_vip_exchange_bg.png',
            width: 106.w,
            height: 79.w,
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              margin: EdgeInsets.only(top: 10.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${controller.exchangeIntegral.prizeList?[index].prizeName}",
                    style: TextStyle(
                      fontSize: 14.w,
                      color: COLOR.hexColor('#333333'),
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 5.w)),
                  Text(
                    "花费${controller.exchangeIntegral.prizeList?[index].needIntegral}积分",
                    style: TextStyle(
                      fontSize: 11.w,
                      color: COLOR.hexColor('#333333'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
