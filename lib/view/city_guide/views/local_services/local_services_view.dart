import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/selected_service_provider/selected_service_provider.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/widgets/build_error_view.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/widgets/build_local_cities_list.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/widgets/build_local_service_header.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/widgets/build_local_service_place_list.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/widgets/build_local_services_list.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/widgets/build_place_not_found.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/widgets/build_shimmer_view.dart';
import '../../../../providers/cities_provider/cities_provider.dart';
import '../../../../providers/city_guide/interactive_map_of_quebec/places_provider.dart';

class QuebecLocalServicesView extends ConsumerStatefulWidget {
  const QuebecLocalServicesView({super.key});

  static String route = "QuebecLocalServicesView";

  @override
  ConsumerState<QuebecLocalServicesView> createState() =>
      _QuebecLocalServicesViewState();
}

class _QuebecLocalServicesViewState
    extends ConsumerState<QuebecLocalServicesView> {
  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectedCityGuideProvider);
    final selectedService = ref.watch(selectedServiceProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              const BuildLocalServiceHeader(),
              25.hb,
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BuildLocalServicesList(
                          selectedService: selectedCategory ?? 'Select service'),
                      14.hb,
                      if (selectedService != null)
                        BuildLocalCitiesList(
                          selectedCity: selectedCity ?? 'Select city',
                          ref: ref,
                        ),
                      14.hb,
                      if (selectedCity != null && selectedService != null)
                        Consumer(builder: (context, ref, child) {
                          final placesAsyncValue = ref.watch(
                              localServicePlacesApiProvider(selectedCity));

                          return placesAsyncValue.when(
                              data: (placeModel) {
                                if (placeModel == null ||
                                    placeModel.results!.isEmpty) {
                                  return BuildPlaceNotFound(
                                      selectedService: selectedService,
                                      selectedCity: selectedCity);
                                }
                                return LocalServicePlaceList(
                                    placeModel: placeModel,
                                    selectedService: selectedService);
                              },
                              loading: () => const BuildShimmerView(),
                              error: (err, stack) => BuildErrorView(
                                  err: err.toString(),
                                  stack: stack.toString()));
                        }),
                    ],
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
