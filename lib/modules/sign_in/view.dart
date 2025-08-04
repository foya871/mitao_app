import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/utils/color.dart';

import 'controller.dart';

const _weeksTexts = [
  '',
  '一',
  '二',
  '三',
  '四',
  '五',
  '六',
  '日',
];

class _DaySignIn extends StatelessWidget {
  const _DaySignIn(
      {required this.dayNo, required this.status, required this.integral});

  final bool status;

  final int dayNo;

  final int integral;

  @override
  Widget build(BuildContext context) {
    BoxDecoration decoration = status
        ? const BoxDecoration(
            shape: BoxShape.circle, // 设置为圆形
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFF78248), // 第二种渐变颜色
                Color(0xFFF52C0F), // 第二种渐变颜色
                Color(0xFFF5019A),
              ],
              stops: [0.07, 0.60, 1.0],
            ),
          )
        : const BoxDecoration(
            shape: BoxShape.circle, // 设置为圆形
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFDEA1), // 更新渐变颜色
                Color(0xFFFBB73C), // 更新渐变颜色
                Color(0xFFF6AC54), // 更新渐变颜色
              ],
              stops: [0.07, 0.60, 1.0],
            ));

    return Column(
      children: [
        Container(
          width: 30, // 设置宽度为 30
          height: 30, // 设置高度为 30
          decoration: decoration,
          child: status
              ? const Icon(
                  Icons.check,
                  color: Colors.white,
                )
              : Center(
                  child: Text(
                    '+$integral',
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
        ),
        const SizedBox(
          height: 2,
        ),
        Text(
          '周${_weeksTexts[dayNo]}',
          style: TextStyle(
              fontSize: 12,
              color: !status
                  ? COLOR.hexColor('#999999')
                  : COLOR.hexColor('#F52034')),
        )
      ],
    );
  }
}

class _SignInRule extends StatelessWidget {
  const _SignInRule({required this.tag});

  final String tag;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          height: MediaQuery.of(context).size.height * 0.5,
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 16.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                child: const Text(
                  "签到规则",
                  style: TextStyle(
                      fontSize: 16,
                      color: Color(0xff333333),
                      fontWeight: FontWeight.w700),
                ),
              ),
              const Divider(),
              // SizedBox(
              //   height: 12,
              // ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("1.每日签到和做任务可获得相应积分。"),
                      // SizedBox(
                      //   height: 4,
                      // ),
                      Text("2.使用过程中不找零、不兑现、不开发票、不可转移至 其他账户。"),
                      // SizedBox(
                      //   height: 4,
                      // ),
                      Text("3.使用积分进行兑换，兑换申请一经提交，一律不能取消 （除奖品缺货等特殊情况）"),
                      // SizedBox(
                      //   height: 4,
                      // ),
                      Text("4.实物奖品会通过快递15个工作日内完成发货，因地址不对造成无法收到快递，平台不会补寄奖品。"),
                      // SizedBox(
                      //   height: 4,
                      // ),
                      Text("5.所有发货奖品包邮，不收取兑换人任何费用。"),
                      // SizedBox(
                      //   height: 4,
                      // ),
                      Text("6.积分有效期为1年，过期自动清理。"),
                      // SizedBox(
                      //   height: 4,
                      // ),
                      Text("7.平台保留最终解释权")
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  SignInController controller = Get.put(SignInController());

  final String _ruleDialogTag = 'rule_dialog';

  @override
  void initState() {
    super.initState();
    controller.initSignInInfo();
  }

  void _viewRule() {
    SmartDialog.show(
      tag: _ruleDialogTag,
      builder: (_) => _SignInRule(
        tag: _ruleDialogTag,
      ),
      alignment: Alignment.center,
    );
  }

  Widget _buildTip() {
    return GetBuilder<SignInController>(
      builder: (controller) {
        return Row(
          children: [
            RichText(
              text: TextSpan(
                  style: TextStyle(
                    fontSize: 12,
                    color: COLOR.hexColor('#333333'),
                  ),
                  children: [
                    const TextSpan(
                      text: "每日签到",
                    ),
                    const WidgetSpan(
                        child: SizedBox(
                      width: 2,
                    )),
                    TextSpan(
                        text: "连续签到",
                        style: TextStyle(color: COLOR.hexColor('#788CFF'))),
                    const WidgetSpan(
                        child: SizedBox(
                      width: 2,
                    )),
                    TextSpan(
                        text: "${controller.signInInfo.signCount ?? 0}天",
                        style: TextStyle(color: COLOR.hexColor('#788CFF'))),
                  ]),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSignInButton() {
    return GetBuilder<SignInController>(
      builder: (controller) {
        if (controller.signInInfo.weekSignInLogs == null) {
          return const SizedBox.shrink();
        }
        if (controller.signInInfo.weekSignInLogs!.isEmpty) {
          return const SizedBox.shrink();
        }
        final exsit =
            controller.signInInfo.weekSignInLogs!.every((e) => e.today != null);
        if (!exsit) {
          return const SizedBox.shrink();
        }
        String text = controller.todaySignIned ? '今日已签到' : '今日签到';

        BoxDecoration decoration = controller.todaySignIned
            ? BoxDecoration(
                color: COLOR.hexColor('#d8d8d8'),
                borderRadius: BorderRadius.circular(19.5),
              )
            : BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFFBD96), // 更新渐变颜色
                    Color(0xFFF87F3A), // 更新渐变颜色
                  ],
                  stops: [0.0, 1.0],
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0xFFFFDECB),
                    offset: Offset(0, 2),
                    blurRadius: 4,
                  ),
                ],
                borderRadius: BorderRadius.circular(19.5),
              );

        return GestureDetector(
          onTap: () {
            controller.sigin();
          },
          child: Center(
            child: Container(
              width: 216,
              height: 39,
              decoration: decoration,
              child: Center(
                child: Text(
                  text,
                  style: const TextStyle(fontSize: 14, color: Colors.white),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRuleAndIntegral() {
    TextStyle style = TextStyle(
      fontSize: 14,
      color: COLOR.hexColor('#666666'),
      letterSpacing: 0,
    );
    return GetBuilder<SignInController>(
      builder: (controller) {
        return Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  _viewRule();
                },
                child: Text(
                  '规则',
                  style: style,
                ),
              ),
              const SizedBox(
                width: 18,
              ),
              Container(
                width: 2,
                height: 12,
                color: COLOR.hexColor('#c0c0c0'),
              ),
              const SizedBox(
                width: 18,
              ),
              Text(
                '我的积分: ',
                style: style,
              ),
              Text(
                '${controller.signInInfo.integral ?? 0}',
                style: TextStyle(
                  fontSize: 14,
                  color: COLOR.hexColor('#DD001B'),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildWeeks() {
    return GetBuilder<SignInController>(builder: (controller) {
      //
      if (controller.signInInfo.weekSignInLogs == null) {
        return const SizedBox.shrink();
      }

      if (controller.signInInfo.weekSignInLogs!.isEmpty) {
        return const SizedBox.shrink();
      }

      List<Widget> children = (controller.signInInfo.weekSignInLogs ?? [])
          .map((day) => _DaySignIn(
                status: day.status == 1,
                dayNo: day.dayNo!,
                integral: day.rewardIntegral ?? 0,
              ))
          .toList();
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: children,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 14.0),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFE0F9F4),
            Color(0xFFFFF0FB),
          ],
          stops: [0.01, 1.0],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(123, 123, 123, 0.16),
            offset: Offset(0, 2),
            blurRadius: 6,
          ),
          BoxShadow(
            color: Color.fromRGBO(255, 255, 255, 0.50),
            // inset: true,
            blurRadius: 2,
          ),
        ],
        borderRadius: BorderRadius.circular(8), // 设置圆角半径
      ),
      child: Column(
        children: [
          _buildTip(),
          const SizedBox(
            height: 18,
          ),
          _buildWeeks(),
          const SizedBox(
            height: 23,
          ),
          _buildSignInButton(),
          const SizedBox(
            height: 18,
          ),
          _buildRuleAndIntegral()
        ],
      ),
    );
  }
}
