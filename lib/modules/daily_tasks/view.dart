import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/model/sign_in_mission_model/sign_in_mission_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/main/controllers/main_controller.dart';

import 'controller.dart';

class DailyTasks extends StatefulWidget {
  const DailyTasks({super.key});

  @override
  State<DailyTasks> createState() => _DailyTasksState();
}

class _DailyTasksState extends State<DailyTasks> {
  DailyTasksController controller = Get.put(DailyTasksController());

  @override
  void initState() {
    super.initState();
    controller.initMissions();
  }

  void _jump2WorkMission(int missionType) {
    /// 点击评论回复 跳转 社区页面
    /// 点击社区发布 跳转 社区页面
    if (missionType == 1 || missionType == 7) {
      Get.back();
      Get.find<MainController>().currentIndex.value = 1;
      return;
    }

    if (missionType == 3) {
      Get.back();
      Get.find<MainController>().currentIndex.value = 4;
      return;
    }

    /// 点击分享  跳转 分享
    if (missionType == 2) {
      Get.toNamed(Routes.share);
      return;
    }

    /// 点击首充  跳转 充值页面
    if (missionType == 4) {
      Get.toNamed(Routes.recharge);
      return;
    }

    /// 点击购买金币视频 跳转 首页推荐
    if (missionType == 5) {
      Get.toNamed(Routes.main);

      return;
    }
  }

  Widget _buildMissionActionButton(SignInMissionModel mission) {
    return GetBuilder<DailyTasksController>(
      builder: (controller) {
        /// 任务状态：1-未完成，2-未领取，3-已领取
        var status = mission.status;
        // var status = 1;

        String text = status == 1
            ? '去完成'
            : status == 2
                ? '待领取'
                : '已领取';

        Color fontColor = status == 1 ? const Color(0xffDD001B) : Colors.white;

        LinearGradient gradient = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF78248), // 第二种渐变颜色
            Color(0xFFF52C0F), // 第二种渐变颜色
            Color(0xFFF5019A),
          ],
          stops: [0.07, 0.60, 1.0],
        );

        BoxBorder border = Border.all(
          width: 1,
          color: const Color(0xffDD001B),
        );

        return GestureDetector(
          onTap: () {
            if (status == 3) {
              SmartDialog.showToast('任务已经完成啦');
              return;
            }

            if (status == 2) {
              controller.getMissionIntegral(mission.missionId!);
              return;
            }

            _jump2WorkMission(mission.missionType!);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 13),
            decoration: BoxDecoration(
                color: status == 3 ? const Color(0xffd8d8d8) : null,
                gradient: status == 2 ? gradient : null,
                borderRadius: BorderRadius.circular(11),
                border: status == 1 ? border : null),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11,
                color: fontColor,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMission(SignInMissionModel mission) {
    return GetBuilder<DailyTasksController>(
      builder: (controller) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFfef3f4),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      // color: Colors.black12,
                    ),
                    height: 33,
                    width: 33,
                    child: ImageView(
                        src: mission.missionLogo ?? '',
                        borderRadius: BorderRadius.circular(33 / 2)),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                          text: mission.missionName ?? '',
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xff333333)),
                        ),
                        TextSpan(
                            text: "+${mission.integral}积分",
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xffff0000),
                            ))
                      ])),
                      Text(
                        mission.missionDesc ?? '',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF999999),
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  )
                ],
              ),
              _buildMissionActionButton(mission)
            ],
          ),
        );
      },
    );
  }

  Widget _buildMissionList() {
    return GetBuilder<DailyTasksController>(builder: (controll) {
      List missionList = controll.missions;

      return ListView.separated(
        padding: const EdgeInsets.all(0),
        shrinkWrap: true, // 根据内容大小收缩
        physics: const NeverScrollableScrollPhysics(), // 禁用滚动
        itemCount: missionList.length,
        itemBuilder: (context, index) {
          return _buildMission(missionList[index]);
        },
        separatorBuilder: (context, index) {
          return const SizedBox(
            height: 10,
          );
        },
      );
    });
  }

  Widget _buildTitle() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '做任务领取奖励',
          style: TextStyle(fontSize: 16, color: Color(0xFF333333)),
        ),
        Text(
          '每日零点刷新',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF666666),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(123, 123, 123, 0.16), // 设置阴影颜色
            offset: Offset(0, 2), // 设置阴影偏移
            blurRadius: 6, // 设置模糊半径
            spreadRadius: 0, // 设置扩散半径
          ),
        ],
        borderRadius: BorderRadius.circular(8), // 设置圆角半径
      ),
      child: Column(
        children: [
          _buildTitle(),
          const SizedBox(
            height: 15,
          ),
          _buildMissionList(),
        ],
      ),
    );
  }
}
