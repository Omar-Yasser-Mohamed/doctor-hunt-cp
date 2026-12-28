import 'package:doctor_hunt/app/core/extensions/sized_box_extentions.dart';
import 'package:doctor_hunt/app/core/theme/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/app_shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class NotificationCardShimmer extends StatelessWidget {
  const NotificationCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppShimmerBox(
            width: 44,
            height: 44,
            borderRadius: 12,
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppShimmerBox(
                  width: 150.w,
                  height: 14.h,
                  borderRadius: 6,
                ),
                8.height,
                AppShimmerBox(
                  width: double.infinity,
                  height: 12.h,
                  borderRadius: 6,
                ),
                6.height,
                AppShimmerBox(
                  width: 80.w,
                  height: 10.h,
                  borderRadius: 6,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationsListShimmer extends StatelessWidget {
  const NotificationsListShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16),
      itemCount: itemCount,
      separatorBuilder: (_, _) => 12.height,
      itemBuilder: (_, _) => const NotificationCardShimmer(),
    );
  }
}
