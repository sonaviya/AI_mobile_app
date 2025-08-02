import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../view/health_and_social_service/views/social_service/widgets/community_filter_widget.dart';

// Service Dropdown
final isDropdownOpenProvider = StateProvider<bool>((ref) => false);
final filteredServicesProvider = Provider<List<String>>((ref) {
  final query = ref.watch(searchQueryProvider);
  final services = [
    'Service 1',
    'Service 2',
    'Service 3',
  ];
  if (query.isEmpty) {
    return services;
  } else {
    return services
        .where((service) => service.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
});
// Region Dropdown
final isDropdownOpenProvider1 = StateProvider<bool>((ref) => false);
final filteredRegionsProvider = Provider<List<String>>((ref) {
  final query = ref.watch(searchQueryProvider);
  final regions = [
    'Regions 1',
    'Regions 2',
    'Regions 3',
  ];
  if (query.isEmpty) {
    return regions;
  } else {
    return regions
        .where((regions) => regions.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
});
// City Dropdown
final isDropdownOpenProvider2 = StateProvider<bool>((ref) => false);
final filteredCitiesProvider = Provider<List<String>>((ref) {
  final query = ref.watch(searchQueryProvider);
  final cities = [
    'Cities 1',
    'Cities 2',
    'Cities 3',
  ];
  if (query.isEmpty) {
    return cities;
  } else {
    return cities
        .where((cities) => cities.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
});
// Language Dropdown
final isDropdownOpenProvider3 = StateProvider<bool>((ref) => false);
final filteredLanguagesProvider = Provider<List<String>>((ref) {
  final query = ref.watch(searchQueryProvider);
  final languages = [
    'Languages 1',
    'Languages 2',
    'Languages 3',
  ];
  if (query.isEmpty) {
    return languages;
  } else {
    return languages
        .where((languages) =>
            languages.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
});

final searchQueryProvider = StateProvider<String>((ref) => "");

// Selected Services Provider
final selectedServicesProvider =
    StateNotifierProvider<SelectedServicesNotifier, Set<String>>(
        (ref) => SelectedServicesNotifier());

class SelectedServicesNotifier extends StateNotifier<Set<String>> {
  SelectedServicesNotifier() : super({});

  void toggleSelection(String service) {
    if (state.contains(service)) {
      state = {...state}..remove(service);
    } else {
      state = {...state}..add(service);
    }
  }

  void clearSelection() {
    state = {};
  }
}

//Selected Region Provider
final selectedRegionsProvider =
    StateNotifierProvider<SelectedRegionsNotifier, Set<String>>(
        (ref) => SelectedRegionsNotifier());

class SelectedRegionsNotifier extends StateNotifier<Set<String>> {
  SelectedRegionsNotifier() : super({});

  void toggleSelection(String region) {
    if (state.contains(region)) {
      state = {...state}..remove(region);
    } else {
      state = {...state}..add(region);
    }
  }

  void clearSelection() {
    state = {};
  }
}

//Selected Cities Provider
final selectedCitiesProvider =
    StateNotifierProvider<SelectedCitiesNotifier, Set<String>>(
        (ref) => SelectedCitiesNotifier());

class SelectedCitiesNotifier extends StateNotifier<Set<String>> {
  SelectedCitiesNotifier() : super({});

  void toggleSelection(String cities) {
    if (state.contains(cities)) {
      state = {...state}..remove(cities);
    } else {
      state = {...state}..add(cities);
    }
  }

  void clearSelection() {
    state = {};
  }
}

//Selected Language Provider
final selectedLanguagesProvider =
    StateNotifierProvider<SelectedLanguagesNotifier, Set<String>>(
        (ref) => SelectedLanguagesNotifier());

class SelectedLanguagesNotifier extends StateNotifier<Set<String>> {
  SelectedLanguagesNotifier() : super({});

  void toggleSelection(String languages) {
    if (state.contains(languages)) {
      state = {...state}..remove(languages);
    } else {
      state = {...state}..add(languages);
    }
  }

  void clearSelection() {
    state = {};
  }
}
