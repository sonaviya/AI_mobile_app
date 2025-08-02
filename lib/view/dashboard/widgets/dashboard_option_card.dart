import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:ir_mobile_app/component_library/utils/enums/dashboard_option.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/dashboard_option_provider/current_dashboard_option_provider.dart';

import '../../../providers/location_provider/location_provider.dart';

class DashboardOptionCard extends ConsumerWidget {
  const DashboardOptionCard({required this.option, super.key});

  final DashboardOption option;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentOption = ref.watch(currentDashboardOptionProvider);

    return InkWell(
      borderRadius: BorderRadius.circular(18.r),
      onTap: () async {
        if (option.name == 'City\nguide') {
          if (currentLat.isEmpty && currentLng.isEmpty) {
            final navigator = Navigator.of(context);
            final scaffoldMessenger = ScaffoldMessenger.of(context);
            final locationNotifier = ref.read(locationProvider.notifier);
            final mounted = context.mounted;

            try {
              /// Show loading dialog
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) =>
                    const Center(child: CircularProgressIndicator()),
              );

              /// Fetch location (updates state)
              await locationNotifier.fetchLocation();

              /// Close loading dialog
              if (!mounted) return;
              navigator.pop();

              /// Read updated location data
              final location = ref.read(locationProvider);

              /// Check for errors
              if (location.error != null) {
                scaffoldMessenger.showSnackBar(
                  SnackBar(content: Text(location.error!)),
                );
                return;
              }

              /// Navigate to next screen
              navigator.pushNamed(option.route);
            } catch (e) {
              if (!mounted) return;
              navigator.pop();
              scaffoldMessenger.showSnackBar(
                const SnackBar(
                    content: Text("Please enable location services.")),
              );
            }
          } else {
            ref.read(currentDashboardOptionProvider.notifier).state = option;
            await Future.delayed(const Duration(milliseconds: 300));
            if (!context.mounted) return;
            Navigator.pushNamed(context, option.route);
          }
        } else {
          ref.read(currentDashboardOptionProvider.notifier).state = option;
          await Future.delayed(const Duration(milliseconds: 300));
          if (!context.mounted) return;
          Navigator.pushNamed(context, option.route);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 100.h,
        decoration: BoxDecoration(
          color: currentOption == option
              ? AppColors.black.withOpacity(0.05)
              : Colors.transparent,
          border: currentOption == option
              ? Border.all(
                  color: AppColors.black.withOpacity(0.1),
                )
              : null,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 10.w,
                  right: 10.w,
                ),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Center(
                          child: Image.asset(
                            option.icon,
                            width: 50.sp,
                            height: 50.sp,
                          ),
                        ),
                      ],
                    ),
                    10.hb,
                    Center(
                      child: Text(
                        option.name,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textLightBlackColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
