import 'package:mitao_app/components/ad_banner/ad_banner.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'unbox_history_record_page.dart';
import 'unbox_search_result_page.dart';
import 'unbox_info_page_controller.dart';

class UnboxInfoPage extends GetView<UnboxInfoPageController> {
  const UnboxInfoPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.transparent,
        title: Text(
          '信息开盒',
          style: TextStyle(
            color: const Color(0xff333333),
            fontSize: 17.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.w),
          child: Container(
            color: const Color(0x19000000),
            height: 1.w,
          ),
        ),
      );

  _buildHead() {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Container(
                width: double.infinity,
                height: 36.w,
                decoration: BoxDecoration(
                  color: const Color(0xffeeeeee),
                  borderRadius: BorderRadius.circular(18.w),
                ),
                child: Center(
                  child: Text(
                    '当前剩余免费查询次数：${controller.user.archiveNum ?? 0}',
                    style: TextStyle(
                      color: const Color(0xff333333),
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ).marginOnly(right: 10.w),
            ),
            Container(
              width: 106.w,
              height: 36.w,
              decoration: BoxDecoration(
                color: const Color(0xffF75159),
                borderRadius: BorderRadius.circular(18.w),
              ),
              child: Center(
                child: Text(
                  '领取免费次数',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.w,
                  ),
                ),
              ),
            ).onOpaqueTap(() {
              Get.toNamed(Routes.vip);
            }),
          ],
        ).marginOnly(left: 12.w, top: 20.w, right: 12.w),
        Container(
          width: double.infinity,
          height: 170.w,
          decoration: BoxDecoration(
            color: const Color(0xffeeeeee),
            borderRadius: BorderRadius.circular(6.w),
          ),
          child: Center(
            child: Column(
              children: <Widget>[
                Text(
                  '请输入你要查询的方向',
                  style: TextStyle(
                    color: const Color(0xff333333),
                    fontSize: 15.w,
                  ),
                ).marginOnly(top: 14.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        width: 152.w,
                        height: 42.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(AppImagePath.unbox_unbox_btn),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '身份证查询',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        controller.defaultText.value = '请输入身份证号';
                        searchDialog('identity');
                      }),
                    ),
                    Expanded(
                      child: Container(
                        width: 152.w,
                        height: 42.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              AppImagePath.unbox_unbox_btn,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '手机号查询',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).marginOnly(left: 8.w).onOpaqueTap(() {
                        controller.defaultText.value = '请输入手机号';
                        searchDialog('phone');
                      }),
                    ),
                  ],
                ).marginOnly(left: 10.w, top: 24.w, right: 10.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        width: 152.w,
                        height: 42.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(AppImagePath.unbox_unbox_btn),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'QQ号查询',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        controller.defaultText.value = '请输入QQ号';
                        searchDialog('qq');
                      }),
                    ),
                    Expanded(
                      child: Container(
                        width: 152.w,
                        height: 42.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(AppImagePath.unbox_unbox_btn),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '微博账号查询',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).marginOnly(left: 8.w).onOpaqueTap(() {
                        controller.defaultText.value = '请输入微博账号';
                        searchDialog('weibo');
                      }),
                    ),
                  ],
                ).marginOnly(left: 10.w, top: 8.w, right: 10.w),
              ],
            ),
          ),
        ).marginOnly(left: 12.w, top: 20.w, right: 12.w),
      ],
    ).sliver;
  }

  _buildTabBar() {
    var indicatorColor = const Color(0xffF75159);
    var selectedColor = const Color(0xff333333);
    var unselectedColor = const Color(0xff666666);

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 15.w,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 15.w,
    );

    return SizedBox(
      height: 25.w,
      child: TabBar(
        controller: controller.tabController,
        isScrollable: false,
        indicatorColor: indicatorColor,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        indicator: EasyFixedIndicator(
          color: indicatorColor,
          width: 20.w,
          height: 3.w,
        ),
        tabs: controller.tabs.map((e) => Tab(text: e)).toList(),
      ).marginOnly(left: 95.w, right: 95.w),
    ).marginOnly(top: 20.w, bottom: 10.w).sliver;
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        UnboxSearchResultPage(),
        const UnboxHistoryRecordPage(),
      ],
    );
  }

  _buildInput() {
    return Container(
      width: 256.w,
      height: 50.w,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: const Color(0xffeeeeee),
        borderRadius: BorderRadius.circular(6.w),
      ),
      child: TextField(
        focusNode: controller.focusNode,
        controller: controller.commTextController,
        maxLines: 1,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: const Color(0xff333333),
          fontSize: 13.w,
        ),
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 8.w, bottom: 3.w),
            hintText: controller.defaultText.value,
            hintStyle: TextStyle(
              color: const Color(0xff666666),
              fontSize: 13.w,
            ),
            enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
            focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
      ),
    ).marginOnly(left: 15.w, top: 30.w, right: 15.w);
  }

  Future searchDialog(String type) {
    controller.commTextController.text = '';
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: 286.w,
            height: 238.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.w),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '请输入要查询的信息',
                  style: TextStyle(
                    color: const Color(0xff333333),
                    fontSize: 16.w,
                    fontWeight: FontWeight.w600,
                  ),
                ).marginOnly(top: 35.w),
                _buildInput(),
                Container(
                  width: 200.w,
                  height: 40.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.unbox_unbox_search_btn),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      controller.user.archiveNum! > 0 ? '消耗一次查询次数' : '10金币查询一次',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ).onOpaqueTap(() async {
                      if (controller.commTextController.text.isEmpty) {
                        EasyToast.show('请输入查询信息');
                        return;
                      }

                      Navigator.pop(context);
                      var code = await controller.userArchive(type);
                      if (code == 1019) {
                        chargeDialog();
                      }
                    }),
                  ),
                ).marginOnly(top: 10.w),
                Text(
                  controller.user.archiveNum! > 0
                      ? '剩余可查询次数: ${controller.user.archiveNum}'
                      : '剩余可用金币数量: ${controller.assets.gold}',
                  style: TextStyle(
                    color: const Color(0xff666666),
                    fontSize: 13.w,
                  ),
                ).marginOnly(top: 10.w),
              ],
            ),
          ),
        );
      },
    );
  }

  Future chargeDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: 286.w,
            height: 180.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.w),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '购买失败',
                  style: TextStyle(
                    color: const Color(0xff333333),
                    fontSize: 16.w,
                    fontWeight: FontWeight.w600,
                  ),
                ).marginOnly(top: 35.w),
                Text(
                  '金币不足暂时无法购买',
                  style: TextStyle(
                    color: const Color(0xff666666),
                    fontSize: 14.w,
                    fontWeight: FontWeight.w600,
                  ),
                ).marginOnly(top: 10.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        width: 200.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: const Color(0xffeeeeee),
                          borderRadius: BorderRadius.circular(20.w),
                        ),
                        child: Center(
                          child: Text(
                            '取消',
                            style: TextStyle(
                              color: const Color(0xff666666),
                              fontSize: 15.w,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                    Expanded(
                      child: Container(
                        width: 200.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: const Color(0xffF75159),
                          borderRadius: BorderRadius.circular(20.w),
                        ),
                        child: Center(
                          child: Text(
                            '立即充值',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15.w,
                            ),
                          ).onOpaqueTap(() async {
                            Navigator.pop(context);
                            Get.toNamed(Routes.vip);
                          }),
                        ),
                      ).marginOnly(left: 15.w),
                    ),
                  ],
                ).marginOnly(left: 15, top: 30.w, right: 15.w),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            const AdBanner.index()
                .marginOnly(top: 12.w, left: 13.w, right: 13.w)
                .sliver,
            _buildHead(),
            _buildTabBar(),
          ];
        },
        body: _buildTabBarView(),
      ),
    );
  }
}
