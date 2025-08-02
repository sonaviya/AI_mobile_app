import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/saved/widget/build_saved_header.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/saved/widget/saved_job_card.dart';
import '../../../component_library/colors/app_colors.dart';

class SavedScreen extends ConsumerStatefulWidget {
  const SavedScreen({super.key});

  static String route = "SavedScreen";

  @override
  ConsumerState<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends ConsumerState<SavedScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            const BuildSavedHeader(),
            20.hb,
            TabBar(
              controller: _tabController,
              labelColor: AppColors.textLightBlackColor1,
              unselectedLabelColor: Colors.grey,
              indicatorColor: AppColors.primaryColor,
              indicatorSize: TabBarIndicatorSize.label,
              indicator: RoundedUnderlineTabIndicator(
                color: AppColors.primaryColor, // Change to your color
                width: 60.w, // Adjust width as needed
                height: 6.h, // Adjust thickness
              ),
              labelStyle:
                  TextStyle(fontWeight: FontWeight.w500, fontSize: 13.sp),
              tabs: const [
                Tab(
                  text: "Favorite Application",
                ),
                Tab(text: "Applied Shortlisted"),
              ],
            ),
            10.hb,
            Expanded(
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _tabController,
                children: [
                  _buildFavoriteApplication(),
                  _buildAppliedShortListed()
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }

  Widget _buildFavoriteApplication() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.hb,
          Text(
            '5 Jobs you saved',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.primaryColorTemp,
              fontWeight: FontWeight.w500,
            ),
          ),
          14.hb,
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: 4,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 14.sp),
                child: InkWell(onTap: () {}, child:  SavedJobCardWidget(
                  isAppliedShortlisted: false,
                )),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAppliedShortListed() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.hb,
          Text(
            '2 Job Applied on Shortlisted',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.primaryColorTemp,
              fontWeight: FontWeight.w500,
            ),
          ),
          14.hb,
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: 2,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 14.sp),
                child: InkWell(onTap: () {}, child:  SavedJobCardWidget(isAppliedShortlisted: true,)),
              );
            },
          ),
        ],
      ),
    );
  }
}

class RoundedUnderlineTabIndicator extends Decoration {
  final Color color;
  final double width;
  final double height;

  const RoundedUnderlineTabIndicator({
    required this.color,
    this.width = 40.0, // Width of the indicator line
    this.height = 4.0, // Thickness of the line
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _RoundedUnderlinePainter(this, onChanged);
  }
}

class _RoundedUnderlinePainter extends BoxPainter {
  final RoundedUnderlineTabIndicator decoration;

  _RoundedUnderlinePainter(this.decoration, VoidCallback? onChanged)
      : super(onChanged);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final double xCenter =
        offset.dx + (configuration.size!.width - decoration.width) / 2;
    final double yBottom =
        offset.dy + configuration.size!.height - decoration.height / 500;

    final Paint paint = Paint()
      ..color = decoration.color
      ..strokeCap = StrokeCap.round // Rounded edges
      ..strokeWidth = decoration.height;

    // Draw the rounded underline
    canvas.drawLine(
      Offset(xCenter, yBottom),
      Offset(xCenter + decoration.width, yBottom),
      paint,
    );
  }
}
