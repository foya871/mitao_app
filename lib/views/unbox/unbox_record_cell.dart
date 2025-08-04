import 'package:mitao_app/model/community/archive_model.dart';
// import 'package:mitao_app/theme/color.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class UnboxRecordCell extends StatelessWidget {
  UnboxRecordCell({
    super.key,
    required this.model,
  });

  final ArchiveModel model;
  final RxBool isExpanded = true.obs;

  @override
  Widget build(BuildContext context) {
    var typeTxt = '';
    if (model.type != null) {
      if (model.type == 'phone') {
        typeTxt = '手机号';
      } else if (model.type == 'qq') {
        typeTxt = 'QQ号';
      } else if (model.type == 'weibo') {
        typeTxt = '微博账号';
      } else if (model.type == 'identity') {
        typeTxt = '身份证号';
      }
    }
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xffeeeeee),
        borderRadius: BorderRadius.circular(6.w),
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${Utils.dateFmt(model.createdAt ?? '', [
                            'yyyy',
                            '.',
                            'mm',
                            '.',
                            'dd'
                          ])}查询',
                      style: TextStyle(
                        color: const Color(0xff333333),
                        fontSize: 14.w,
                      ),
                    ),
                    Text(
                      '$typeTxt：${model.accountNo ?? ''}',
                      style: TextStyle(
                        color: const Color(0xffF75159),
                        fontSize: 13.w,
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(
                AppImagePath.unbox_unbox_record_copy,
                width: 70.w,
                height: 28.w,
              ).onOpaqueTap(() async {
                await Clipboard.setData(ClipboardData(text: model.info ?? ''));
                EasyToast.show('复制成功');
              }),
            ],
          ),
          Obx(() => Text(
                model.info ?? '',
                style: TextStyle(
                  color: const Color(0xff333333),
                  fontSize: 14.w,
                ),
                maxLines: isExpanded.value ? null : 4,
                overflow: isExpanded.value
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
              )).marginOnly(top: 10.w),
          Obx(() => Image.asset(
                isExpanded.value
                    ? AppImagePath.unbox_unbox_shrink
                    : AppImagePath.unbox_unbox_expand,
                width: 42.w,
                height: 17.w,
              )).marginOnly(top: 10.w).onOpaqueTap(() {
            isExpanded.value = !isExpanded.value;
          }),
        ],
      ).marginOnly(left: 10.w, top: 10.w, right: 10.w, bottom: 10.w),
    ).marginOnly(left: 12.w, right: 12.w, bottom: 10.w);
  }
}
