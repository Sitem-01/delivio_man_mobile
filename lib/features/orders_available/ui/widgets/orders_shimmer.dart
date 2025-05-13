import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerOrderCard extends StatelessWidget {
  const ShimmerOrderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Shimmer.fromColors(
        baseColor: ColorsManager.gray,
        highlightColor: ColorsManager.lightGray,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shimmer Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              child: Container(
                height: 120.h,
                width: double.infinity,
                color: ColorsManager.white,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Stars
                  Row(
                    children: [
                      Container(
                        height: 15.h,
                        width: 120.w,
                        color: Colors.white,
                      ),
                      const Spacer(),
                      Row(
                        children: List.generate(
                          5,
                          (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            height: 12,
                            width: 12,
                            decoration: const BoxDecoration(
                              color: ColorsManager.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // Categories
                  Container(
                    height: 12.h,
                    width: 200.w,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10.h),

                  // Delivery info and time
                  Row(
                    children: [
                      Container(
                        height: 25.h,
                        width: 100.w,
                        decoration: BoxDecoration(
                          color: ColorsManager.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Container(
                        height: 25.h,
                        width: 80.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 30.h,
                        width: 30.h,
                        decoration: const BoxDecoration(
                          color: ColorsManager.white,
                          shape: BoxShape.circle,
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}