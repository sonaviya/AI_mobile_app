import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/free_legal_aid/widgets/search_legal_aid_widget.dart';

class FreeLegalAidView extends ConsumerWidget {
  const FreeLegalAidView({super.key});

  static const route = 'FreeLegalAidView';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              21.hb,
              const BackButtonWidget(),
              8.hb,
              const SearchLegalAidWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
