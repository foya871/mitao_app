import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/model/sign_in_prize_model/sign_in_prize_model.dart';
import 'controller.dart';

class SignInIntegralPrizeExchangeView extends StatefulWidget {
  const SignInIntegralPrizeExchangeView({super.key});

  @override
  State<SignInIntegralPrizeExchangeView> createState() =>
      _SignInIntegralPrizeExchangeViewState();
}

class _SignInIntegralPrizeExchangeViewState
    extends State<SignInIntegralPrizeExchangeView> {
  SignInIntegralPrizeExchangeController controller =
      Get.put(SignInIntegralPrizeExchangeController());

  @override
  void initState() {
    super.initState();
    controller.initPrizeList();
  }

  Widget _buildTitle() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          '积分兑换',
          style: TextStyle(fontSize: 16, color: Color(0xFF333333)),
        ),
      ],
    );
  }

  Widget _buildPrize(SignInPrizeModel prize) {
    return GetBuilder<SignInIntegralPrizeExchangeController>(
        builder: (controll) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10.w),
              decoration: const BoxDecoration(
                color: Color(0xffE9EFFC),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          prize.prizeName ?? '',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xff333333),
                          ),
                        ),
                        Text(
                          prize.desc ?? '',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xff333333),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 41.w,
                    height: 41.w,
                    child: ImageView(
                      src: prize.image ?? '',
                      width: 41.w,
                      height: 41.w,
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
              color: const Color(0xffffffff),
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "花费${prize.needIntegral}积分",
                    style:
                        const TextStyle(fontSize: 11, color: Color(0xff333333)),
                  ),
                  GestureDetector(
                    onTap: () {
                      controll.exChangePrize(prize);
                    },
                    child: Container(
                      width: 54.w,
                      height: 17.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11),
                        color: const Color(0xffF52443),
                      ),
                      child: const Center(
                        child: Text(
                          "立即兑换",
                          style: TextStyle(
                            fontSize: 9,
                            color: Color(0xffffffff),
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPrizeList() {
    return GetBuilder<SignInIntegralPrizeExchangeController>(
        builder: (controll) {
      List prizeList = controll.prizeList;
      return MasonryGridView.builder(
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        mainAxisSpacing: 12.w,
        crossAxisSpacing: 14.w,
        // controller: _scrollController,
        // primary: true,
        itemCount: prizeList.length,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return _buildPrize(prizeList[index]);
        },
      );

      // return GridView.builder(
      //   itemCount: prizeList.length,
      //   shrinkWrap: true, // 根据内容大小收缩
      //   physics: const NeverScrollableScrollPhysics(), // 禁用滚动
      //   scrollDirection: Axis.vertical,
      //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      //     crossAxisCount: 2,
      //     crossAxisSpacing: 14,
      //     mainAxisSpacing: 12,
      //     // childAspectRatio: 180 / 85,
      //   ),
      //   itemBuilder: (context, index) {
      //     return _buildPrize(prizeList[index]);
      //   },
      // );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          _buildTitle(),
          const SizedBox(
            height: 13,
          ),
          _buildPrizeList(),
        ],
      ),
    );
  }
}
