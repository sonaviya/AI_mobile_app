import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/add_new_appointment_widget.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/add_new_todo_list.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/my_todos_list.dart';

class TodosListView extends StatefulWidget {
  const TodosListView({super.key});
  static String route = "TodosListView";

  @override
  State<TodosListView> createState() => _TodosListViewState();
}

class _TodosListViewState extends State<TodosListView> {
  final _options = [
    'My Tasks List',
    'Add New Task',
  ];

  String _selectedOption = 'My Tasks List';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          24.hb,
          MediaQuery.of(context).padding.top.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const BackButtonWidget(),
                Text(
                  "To Do List",
                  style: TextStyle(
                    color: AppColors.textLightBlackColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400
                  ),
                ),
                28.wb,
              ],
            ),
          ),
          24.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 4.w,
                vertical: 4.h,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.r),
                color: AppColors.backGroundWhiteShaded1,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  _options.length,
                  (index) {
                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedOption = _options[index];
                        });
                      },
                      child: Container(
                        height: 45.h,
                        width: 160.w,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          color: _selectedOption == _options[index]
                              ? AppColors.white
                              : Colors.transparent,
                        ),
                        child: Text(
                          _options[index],
                          style: TextStyle(
                            color: _selectedOption == _options[index]
                                ? AppColors.textLightBlackColor
                                : AppColors.textLightBlackColor.withOpacity(0.6),
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          20.hb,
          if (_selectedOption == 'Add New Task')
            const AddNewToDoWidget()
          else
            const MyTodosListWidget(),
        ],
      ),
    );
  }
}
