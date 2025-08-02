import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/utils/constants/size_config.dart';
import '../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../../component_library/custom_widgets/image_components/image_display_widget.dart';
class UsefulResourcesScreen extends StatelessWidget {
  final List<Map<String, String>> websiteList = [
    {'title': 'Government of Quebec', 'url': 'https://www.quebec.ca'},
    {
      'title': 'Immigration, Refugees and Citizenship Canada (IRCC)',
      'url': 'https://www.canada.ca'
    },
    {
      'title':
      'Commission des normes, de l\'équité, de la santé et de la sécurité du travail (CNESST)',
      'url': 'https://www.cnesst.gouv.qc.ca'
    },
    {'title': 'Régie du logement du Québec', 'url': 'https://www.rdl.gouv.qc.ca'},
    {'title': 'Quebec City Tourism', 'url': 'https://www.quebecregion.com'},
    {'title': 'Montreal Tourism', 'url': 'https://www.mtl.org'},
    {'title': 'Job Bank Canada', 'url': 'https://www.jobbank.gc.ca'},
    {'title': 'Indeed', 'url': 'https://www.indeed.com'},
  ];

  UsefulResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color:  const Color(0xFFFEFFFF),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: websiteList.length,
        itemBuilder: (context, index) {
          final item = websiteList[index];
          return Padding(
            padding:  EdgeInsets.all(8.0.w),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 10,
                    offset: Offset(0, 2),
                    color: Color(0xff0265cb14),
                  ),
                ],
                borderRadius: BorderRadius.circular(18.r),
                border: Border.all(
                    color: AppColors.black.withOpacity(0.1)),
              ),
              child: InkWell(
                onTap: () {
                  print('Opening: ${item['url']}');
                },
                child: Padding(
                  padding:  EdgeInsets.all(12.w),
                  child: Row(
                    children: [
                      ImageDisplayWidget(imagePath: Images.useful_resources,height: 28.sp,width: 28.sp,),
                      12.wb,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(title:  item['title'] ?? '',fontSize: 16.sp,fontWeight: FontWeight.w600,
                              textColor: AppColors.primaryColorTemp,),
                            8.hb,
                            Text(
                              'Visit Website',
                              style: TextStyle(color: const Color(0xFF0095FF),fontSize: 14.sp,fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}