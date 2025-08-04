import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:mitao_app/model/user/user_info_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/post_community.dart';
import 'package:mitao_app/views/user_service.dart';

class CommunityReleaseView extends StatefulWidget {
  const CommunityReleaseView({super.key});

  @override
  State createState() => _CommunityReleaseViewState();
}

class _CommunityReleaseViewState extends State<CommunityReleaseView> {
  final us = Get.find<UserService>();

  UserInfo get user => us.user;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 10.w,
      left: 144.w,
      right: 144.w,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 112.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: COLOR.hexColor('#FFF52443'),
              borderRadius: BorderRadius.circular((20.w)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.circular(27.w),
                  child: ImageView(
                    src: user.logo ?? "",
                    defaultPlace: AppImagePath.icon_avatar,
                    width: 27.w,
                    height: 27.w,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  '立即发布',
                  maxLines: 1,
                  style: TextStyle(
                    color: COLOR.hexColor('#FFFFFFFF'),
                    fontSize: 12.w,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ).onOpaqueTap(() {
        showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                width: double.infinity,
                height: 185.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.w),
                    topRight: Radius.circular(16.w),
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Padding(
                          padding: EdgeInsets.all(14.w),
                          child: SizedBox(width: 14.w),
                        ),
                        Expanded(
                          child: Container(
                            alignment: Alignment.center, // 使文字居中
                            child: Text(
                              '发布类型',
                              style: TextStyle(
                                color: COLOR.hexColor('#FF333333'),
                                fontSize: 16.w,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(14.w),
                          child: Image.asset(
                            'assets/community/icon_dialog_close.png',
                            width: 14.w,
                            height: 14.w,
                          ),
                        ).onOpaqueTap(() {
                          Navigator.pop(context);
                        }),
                      ],
                    ),
                    Divider(color: COLOR.hexColor('#F0F0F0'), height: 1.w),
                    SizedBox(height: 17.w),
                    Padding(
                      padding: EdgeInsets.only(left: 50.w, right: 50.w),
                      child: Row(
                        children: <Widget>[
                          Column(
                            children: <Widget>[
                              Image.asset(
                                'assets/community/icon_release_image.png',
                                width: 50.w,
                                height: 50.w,
                              ),
                              SizedBox(height: 3.w),
                              Text(
                                '图文',
                                style: TextStyle(
                                  color: COLOR.hexColor('#333333'),
                                  fontSize: 16.w,
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            ],
                          ).onOpaqueTap(() {
                            // if (Get.find<UserService>().isVIP == false) {
                            //   permission_alert(
                            //     Get.context!,
                            //     desc: "VIP用户才可以发布哦!",
                            //   );
                            //   return;
                            // }
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const PostCommunity(
                                          type: 1,
                                        )));
                          }),
                          SizedBox(width: 75.w),
                          Column(
                            children: <Widget>[
                              Image.asset(
                                'assets/community/icon_release_video.png',
                                width: 50.w,
                                height: 50.w,
                              ),
                              SizedBox(height: 3.w),
                              Text(
                                '视频',
                                style: TextStyle(
                                  color: COLOR.hexColor('#333333'),
                                  fontSize: 16.w,
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            ],
                          ).onOpaqueTap(() {
                            // if (Get.find<UserService>().isVIP == false) {
                            //   permission_alert(
                            //     Get.context!,
                            //     desc: "VIP用户才可以发布哦!",
                            //   );
                            //   return;
                            // }
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const PostCommunity(
                                          type: 2,
                                        )));
                          }),
                          SizedBox(width: 75.w),
                          Column(
                            children: <Widget>[
                              Image.asset(
                                'assets/community/icon_release_short_video.png',
                                width: 50.w,
                                height: 50.w,
                              ),
                              SizedBox(height: 3.w),
                              Text(
                                '抖阴',
                                style: TextStyle(
                                  color: COLOR.hexColor('#333333'),
                                  fontSize: 16.w,
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            ],
                          ).onOpaqueTap(() {
                            // if (Get.find<UserService>().isVIP == false) {
                            //   permission_alert(
                            //     Get.context!,
                            //     desc: "VIP用户才可以发布哦!",
                            //   );
                            //   return;
                            // }
                            Navigator.pop(context);
                            Get.toNamed(Routes.addlitevideos);
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            });
      }),
    );
  }
}
