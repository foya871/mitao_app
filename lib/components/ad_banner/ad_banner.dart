/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 19:18:58
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-18 19:59:21
 * @FilePath: /mitao_app/lib/src/components/ad_banner.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:carousel_slider/carousel_slider.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/initAdvertisementInfo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';

class AdBanner extends StatelessWidget {
  final String adress;
  final double? height;
  const AdBanner({super.key, required this.adress, this.height = 186});

  const AdBanner.index({super.key, this.height = 186})
      : adress = AdPlaceNameEnum.INDEXBANNER;

  @override
  Widget build(BuildContext context) {
    final ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEXBANNER);
    ValueNotifier<int> idx = ValueNotifier(0);
    return ads.isNotEmpty
        ? Stack(
            alignment: AlignmentDirectional.center,
            children: [
              Container(
                decoration: BoxDecoration(borderRadius: Styles.borderRadius.m),
                clipBehavior: Clip.hardEdge,
                child: CarouselSlider.builder(
                  itemCount: ads.length,
                  itemBuilder: (context, index, pageViewIndex) {
                    return SizedBox(
                      width: double.infinity,
                      height: double.infinity,
                      child: GestureDetector(
                        onTap: () {
                          kAdjump(ads[index], ads[index].adId, 1);
                        },
                        child: ImageView(
                          src: ads[index].adImage ?? '',
                          fit: BoxFit.fill,
                        ),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 1,
                    aspectRatio: (372 / (height ?? 186)),
                    onPageChanged: (index, reason) {
                      idx.value = index;
                    },
                  ),
                ),
              ),
              Positioned(
                bottom: 10.w,
                width: 340.w,
                child: ValueListenableBuilder<int>(
                    valueListenable: idx,
                    builder: (context, value, child) {
                      return Container(
                          alignment: Alignment.center,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                  ads.length,
                                  (index) => Container(
                                        margin: EdgeInsets.only(right: 4.w),
                                        decoration: BoxDecoration(
                                          color: idx.value == index
                                              ? Colors.white
                                              : const Color.fromRGBO(
                                                  0, 0, 0, 0.3),
                                        ),
                                        width: 8.w,
                                        height: 3.w,
                                      ))));
                    }),
              )
            ],
          )
        : const SizedBox.shrink();
  }
}
