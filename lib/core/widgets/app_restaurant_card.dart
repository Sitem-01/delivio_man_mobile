import 'package:delivio_delivery_man/core/helpers/path_images.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RestaurantCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String address;
  final String deliveryTime;
  final String price;
  final VoidCallback? onPressed;

  const RestaurantCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.address,
    required this.deliveryTime,
    required this.price,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.h),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Stack(
            children: [
              // Main content layout
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Circle image
                  ClipOval(
                    child: Image.network(
                      imageUrl,
                      width: 50.w,
                      height: 50.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12.w),

                  // Info section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Row: Name + Price
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                name,
                                style: TextStyles.subTitleLocalisationscreen
                                    .copyWith(
                                        color: ColorsManager.primaryColorDark),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(price, style: TextStyles.titleRestaurantName),
                          ],
                        ),
                        SizedBox(height: 4.h),

                        // Address
                        Text(
                          address,
                          style: TextStyles.restaurantAdresse,
                          overflow: TextOverflow.ellipsis,
                        ),

                        SizedBox(height: 8.h),

                        // Delivery time badge
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF3D6), // light yellow
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                '${PathImages.pathImagePng}/moto.png',
                                width: 14.w,
                                height: 14.h,
                              ),
                              SizedBox(width: 5.w),
                              Text(deliveryTime,
                                  style: TextStyles.deliveryTime),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Positioned Action Button (Bottom Right)
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: onPressed,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorsManager.primaryColor,
                    ),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: ColorsManager.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
