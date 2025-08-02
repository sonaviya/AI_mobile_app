import 'package:flutter_riverpod/flutter_riverpod.dart';

/// StateNotifier to manage the selected filter.
class SelectedFilterNotifier extends StateNotifier<String?> {
  SelectedFilterNotifier() : super(null);

  /// Set a new filter (only one can be selected at a time)
  void selectFilter(String filter) {
    state = (state == filter) ? null : filter; // Toggle selection
  }

  /// Clear all filters
  void clearFilters() {
    state = null;
  }
}

/// Riverpod provider for the selected filter
final selectedFilterProvider =
StateNotifierProvider<SelectedFilterNotifier, String?>(
        (ref) => SelectedFilterNotifier());