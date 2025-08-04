import 'package:mitao_app/utils/extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/easy_toast.dart';
import '../../generate/app_image_path.dart';
import 'unbox_info_page_controller.dart';

class UnboxSearchResultPage extends StatelessWidget {
  UnboxSearchResultPage({super.key});

  final UnboxInfoPageController controller =
      Get.find<UnboxInfoPageController>();

  _buildDefault() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Image.asset(
          AppImagePath.unbox_unbox_search,
          width: 64.w,
          height: 64.w,
        ),
        Text(
          '未进行查询',
          style: TextStyle(
            color: const Color(0xff333333),
            fontSize: 13.w,
          ),
        ).marginOnly(top: 20.w),
      ],
    );
  }

  _buildEmpty() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Image.asset(
          AppImagePath.unbox_unbox_empty,
          width: 64.w,
          height: 64.w,
        ),
        Text(
          '本次未查询到相关信息，消耗',
          style: TextStyle(
            color: const Color(0xff333333),
            fontSize: 13.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '金币/次数已返回',
          style: TextStyle(
            color: const Color(0xff333333),
            fontSize: 13.w,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        height: 380.w,
        decoration: BoxDecoration(
          color: const Color(0xffeeeeee),
          borderRadius: BorderRadius.circular(6.w),
        ),
        child: Stack(
          children: <Widget>[
            Obx(() {
              return controller.success.value != true
                  ? Positioned(
                      top: 85,
                      left: 0,
                      right: 0,
                      child: _buildDefault(),
                    )
                  : (controller.success.value == true &&
                          controller.archive.value.info!.isNotEmpty)
                      ? Positioned(
                          left: 15.w,
                          top: 15.w,
                          right: 15.w,
                          bottom: 55.w,
                          child: SingleChildScrollView(
                            child: Text(
                              controller.archive.value.info ?? '',
                              style: TextStyle(
                                color: const Color(0xff333333),
                                fontSize: 14.w,
                              ),
                            ),
                          ),
                        )
                      : Positioned(
                          top: 85,
                          left: 0,
                          right: 0,
                          child: _buildEmpty(),
                        );
            }),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                width: double.infinity,
                height: 50.w,
                decoration: BoxDecoration(
                  color: const Color(0x50d3d3d3),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(6.w),
                    bottomRight: Radius.circular(6.w),
                  ),
                ),
                child: Center(
                  child: Image.asset(
                    AppImagePath.unbox_unbox_copy,
                    width: 126.w,
                    height: 33.w,
                  ).onOpaqueTap(() async {
                    await Clipboard.setData(ClipboardData(
                        text: controller.archive.value.info ?? ''));
                    EasyToast.show('复制成功');
                  }),
                ),
              ),
            ),
          ],
        ),
      ).marginOnly(left: 12.w, right: 12.w),
    );
  }
}
