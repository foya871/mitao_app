/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-14 16:13:51
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-23 20:58:53
 * @FilePath: /mitao_app/lib/src/views/community/views/post_community.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/image_upload/image_upload.dart';
import 'package:mitao_app/components/video_upload/video_upload.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/postCommunity.dart';

import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/controllers/topic_page_controller.dart';
import 'package:mitao_app/views/community/views/debouncer.dart';

import '../../../routes/routes.dart';

class PostCommunity extends StatefulWidget {
  final int type;
  const PostCommunity({super.key, required this.type});

  @override
  State<StatefulWidget> createState() => _PostCommunity();
}

class _PostCommunity extends State<PostCommunity> {
  TopicPageController vc = Get.put(TopicPageController());
  AppBar _buildAppBar() => AppBar(title: const Text(''));
  PostCommunityParams params = PostCommunityParams.fromJson({});
  ValueNotifier<String> topic = ValueNotifier('');
  var topics = [];
  var title = DateTime.now().toIso8601String();
  Future initTopicData() async {
    final datas = await httpInstance.get(
      url: '/topic/postGetTopic',
    );
    if (datas != null) {
      setState(() {
        topics = datas['data'];
      });
    }
  }

  void success(List<String> imgs) {
    params.images = imgs;
  }

  void videoSucess(Map v) {
    params.video = Video.fromJson({
      'id': v["id"],
      'playTime': v["playTime"],
      'videoUrl': v['uri'],
      'title': v['title'],
    });
  }

  Future publish() async {
    params.topic = vc.topic.value;
    if (params.title!.isEmpty) {
      EasyToast.show('标题不能为空');
      return;
    }
    if (params.topic!.isEmpty) {
      EasyToast.show('圈子不能为空');
      return;
    }
    if (params.images == null && widget.type != 2) {
      EasyToast.show('请上传图片');
      return;
    }
    if (widget.type == 2 && params.video == null) {
      EasyToast.show('请上传视频');
      return;
    }
    params.dynamicType = widget.type;
    await httpInstance.post(
        url: '/community/dynamic/release', body: params.toJson());
    EasyToast.show('发布成功');
    // ignore: use_build_context_synchronously
    Navigator.pop(context);
  }

  @override
  void initState() {
    initTopicData();
    super.initState();
  }

  @override
  void dispose() {
    vc.topic.value = '';
    super.dispose();
  }

  Widget _buildTitle(String title, {bool requireddd = true, String? subtitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(padding: EdgeInsets.symmetric(horizontal: 7.w)),
        Text(
          title,
          style: kTextStyle(COLOR.color_333333, fontsize: 16.w),
        ),
        SizedBox(width: 2.w),
        requireddd == true
            ? Text("*",
                style: kTextStyle(COLOR.hexColor("#FF0000"), fontsize: 16.w))
            : const SizedBox.shrink(),
        subtitle == null
            ? const SizedBox.shrink()
            : Text(subtitle,
                style: kTextStyle(COLOR.color_999999, fontsize: 12.w))
      ],
    );
  }

  final TextEditingController _titleTextController = TextEditingController();
  final TextEditingController _contentTextController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  Widget _buildInput(bool isTitle) {
    return Container(
      width: 372.w,
      height: isTitle ? 36.w : 156.w,
      margin: EdgeInsets.only(top: 12.w, bottom: 20.w, left: 14.w, right: 14.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: COLOR.hexColor('#f5f5f5'),
          borderRadius: BorderRadius.circular(4.w)),
      child: TextField(
          controller: isTitle ? _titleTextController : _contentTextController,
          maxLines: isTitle ? 1 : null,
          onChanged: (v) {
            isTitle ? params.title = v : params.contentText = v;
          },
          style: TextStyle(color: Colors.black, fontSize: 13.w),
          decoration: InputDecoration(
              contentPadding: EdgeInsets.only(bottom: 12.w),
              hintText: isTitle ? "请填写标题(必填)" : "请填写正文(选填)",
              hintStyle:
                  TextStyle(color: COLOR.hexColor('#999999'), fontSize: 13.w),
              enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
              focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))))),
    );
  }

  Widget _buildTopics() {
    if (topics.isEmpty) return const SizedBox.shrink();
    return Obx(() => vc.topic.isNotEmpty
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                alignment: Alignment.center,
                height: 31.w,
                margin: EdgeInsets.only(left: 14.w, top: 12.w),
                padding: EdgeInsets.only(
                    left: 13.w, right: 13.w, top: 5.w, bottom: 9.w),
                decoration: BoxDecoration(
                    color: COLOR.hexColor('#FF0400'),
                    borderRadius: BorderRadius.circular(15.w)),
                child: Text(
                  '#${vc.topic}',
                  style: const TextStyle(color: Colors.white),
                ),
              )
            ],
          )
        : const SizedBox.shrink());
  }

  // ignore: non_constant_identifier_names
  Widget _buildMore() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildTitle('选择圈子'),
            Row(
              children: [
                Text(
                  '查看更多',
                  style: TextStyle(
                      color: COLOR.hexColor('#999999'), fontSize: 11.w),
                ),
                Padding(padding: EdgeInsets.only(right: 4.w)),
                Image.asset(
                  'assets/comics/ic_more.png',
                  width: 7.w,
                ),
                Padding(padding: EdgeInsets.only(right: 14.w))
              ],
            ).onOpaqueTap(() {
              Get.toNamed(Routes.topic, parameters: {"type": "1"});
            })
          ],
        ),
      ],
    );
  }

  Widget _buildImgUp() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _buildTitle('添加图片', requireddd: widget.type == 2 ? false : true),
            Text(
              '(最多9张图片，图片最大为1M)',
              style: TextStyle(color: COLOR.hexColor('#999'), fontSize: 12.w),
            )
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
          child: ImageUpload(
            success: (v) {
              success(v);
            },
          ),
        )
      ],
    );
  }

  Widget _buildVideoUp() {
    return widget.type == 2
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildTitle('添加视频'),
                  Text(
                    '',
                    style: TextStyle(
                        color: COLOR.hexColor('#999'), fontSize: 12.w),
                  )
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
                child: VideoUpload(
                  success: (v) {
                    videoSucess(v);
                  },
                ),
              )
            ],
          )
        : const SizedBox.shrink();
  }

  Widget _buildPriceInput() {
    return Container(
      width: 372.w,
      height: 36.w,
      margin: EdgeInsets.only(top: 12.w, bottom: 20.w, left: 14.w, right: 14.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: COLOR.hexColor('#f5f5f5'),
          borderRadius: BorderRadius.circular(4.w)),
      child: TextField(
          controller: _priceController,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))
          ],
          maxLines: 1,
          onChanged: (v) {
            params.price = int.parse(v);
          },
          style: TextStyle(color: Colors.black, fontSize: 13.w),
          decoration: InputDecoration(
              contentPadding: EdgeInsets.only(bottom: 12.w),
              hintText: "请设置视频价格0～10金币，不设置则免费",
              hintStyle:
                  TextStyle(color: COLOR.hexColor('#999999'), fontSize: 13.w),
              enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
              focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))))),
    );
  }

  final debouncer = Debouncer(milliseconds: 1000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _buildAppBar(),
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Flex(
            direction: Axis.vertical,
            children: [
              Expanded(
                // padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(padding: EdgeInsets.only(top: 10.w)),
                    _buildTitle('标题').sliver,
                    _buildInput(true).sliver,
                    _buildTitle('添加正文', requireddd: false).sliver,
                    _buildInput(false).sliver,
                    _buildMore().sliver,
                    _buildTopics().sliver,
                    SliverPadding(padding: EdgeInsets.only(top: 20.w)),
                    _buildTitle('设置金额', requireddd: false).sliver,
                    _buildPriceInput().sliver,
                    SliverPadding(padding: EdgeInsets.only(top: 20.w)),
                    _buildImgUp().sliver,
                    SliverPadding(padding: EdgeInsets.only(top: 10.w)),
                    _buildVideoUp().sliver,
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: kIsWeb ? 34.w : 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(padding: EdgeInsets.only(left: 14.w)),
                    // Column(
                    //   children: [
                    //     Image.asset(
                    //       'assets/community/ic_draft.png',
                    //       width: 26.w,
                    //       height: 26.w,
                    //     ),
                    //     Text(
                    //       '存草稿',
                    //       style: TextStyle(
                    //           color: COLOR.hexColor('#999999'), fontSize: 11.w),
                    //     )
                    //   ],
                    // ),
                    Container(
                      width: 306.w,
                      height: 40.w,
                      alignment: Alignment.center,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                          color: COLOR.hexColor('#F52443'),
                          borderRadius: BorderRadius.circular(20.w)),
                      child: Text(
                        '发布',
                        style: TextStyle(color: Colors.white, fontSize: 16.w),
                      ),
                    ).onOpaqueTap(() {
                      debouncer.run(() {
                        publish();
                      });
                    }),
                    Padding(padding: EdgeInsets.only(right: 14.w)),
                  ],
                ),
              ),
            ],
          ).onTap(() {
            FocusManager.instance.primaryFocus?.unfocus();
          }),
        ));
  }
}
