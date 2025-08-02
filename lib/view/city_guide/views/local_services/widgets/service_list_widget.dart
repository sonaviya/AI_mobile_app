import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/selected_service_provider/selected_service_provider.dart';

import '../../../../../api_model_classes/city_guide_services_model.dart';
import '../../../../../providers/city_guide/local_services/quebec_local_service_provider.dart';

class ServiceListWidget extends ConsumerStatefulWidget {
  const ServiceListWidget({super.key});

  @override
  ConsumerState<ServiceListWidget> createState() => _ServiceListWidgetState();
}

class _ServiceListWidgetState extends ConsumerState<ServiceListWidget> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedService = ref.watch(selectedServiceProvider) ?? '';
    final servicesState = ref.watch(servicesProvider);

    return Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
      child: Column(
        children: [
          _buildHeader(),
          24.hb,
          Expanded(
            child: servicesState.when(
                data: (cityGuideServices) {
                  if (cityGuideServices?.data == null ||
                      cityGuideServices!.data!.isEmpty) {
                    return const Center(child: Text("No services available"));
                  }

                  final filteredServices =
                      cityGuideServices.data!.where((service) {
                    return service.title!
                        .toLowerCase()
                        .contains(searchQuery.toLowerCase());
                  }).toList();

                  Map<String, List<CityGuideServiceData>> groupedServices = {};
                  for (var service in filteredServices) {
                    if (!groupedServices.containsKey(service.category)) {
                      groupedServices[service.category!] = [];
                    }
                    groupedServices[service.category!]!.add(service);
                  }

                  return Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: groupedServices.entries.map((entry) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // _buildCategoryHeader(entry.key),
                                  // 8.hb,
                                  _buildServiceList(
                                      entry.value, selectedService),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) {
                  print("error --- $err");
                  print("stack --- $stack");
                  return const Center(child: Text("Error loading services"));
                }),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Local Services',
          style: TextStyle(
            fontSize: 16.sp,
            color: AppColors.textLightBlackColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: CircleAvatar(
            radius: 14.r,
            backgroundColor: const Color(0xFF5F6368),
            child: Icon(Icons.close, size: 16.w, color: AppColors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildServiceList(
      List<CityGuideServiceData> services, String selectedService) {
    return Column(
      children: services.map((service) {
        return Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: InkWell(
            borderRadius: BorderRadius.circular(12.r),
            onTap: () async {
              ref.read(selectedServiceProvider.notifier).state =
                  service.keyword;
              ref.read(selectedCategoryProvider.notifier).state = service.title;

              await Future.delayed(const Duration(milliseconds: 200));
              Navigator.pop(context);
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: selectedService == service.title
                    ? const Color(0xFFF2F6FF)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                service.title!,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: selectedService == service.title
                      ? FontWeight.w500
                      : FontWeight.w400,
                  color: selectedService == service.title
                      ? AppColors.primaryColorTemp
                      : const Color(0xFF868686),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
