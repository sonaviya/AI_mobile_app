import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/widgets/listening_comprehension_widget.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/widgets/oral%20_expression_widget.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/widgets/written_comprehension_widget.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/widgets/written_expression_widget.dart';
import '../../../component_library/colors/app_colors.dart';

class ListeningComprehensionScreen extends ConsumerStatefulWidget {
  final String? title;

  const ListeningComprehensionScreen({super.key, this.title});

  static String route = "ListeningComprehensionScreen";

  @override
  ConsumerState<ListeningComprehensionScreen> createState() =>
      _ListeningComprehensionScreenState();
}

class _ListeningComprehensionScreenState
    extends ConsumerState<ListeningComprehensionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: widget.title! == "Listening comprehension"
            ? const ListeningComprehensionWidget()
            : widget.title! == "Written comprehension"
                ? const WrittenComprehensionWidget()
                : widget.title! == "Oral expression"
                    ? const OralExpressionWidget()
                    : const WrittenExpressionWidget());
  }
}
