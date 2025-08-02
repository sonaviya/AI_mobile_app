import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';

enum ActivitiesOption {
  events,
  tickets,
  favorites,
  dashboard;

  String get name {
    if (this == ActivitiesOption.events) {
      return "Events";
    } else if (this == ActivitiesOption.tickets) {
      return "Tickets";
    } else if (this == ActivitiesOption.favorites) {
      return "Favorites";
    } else {
      return "Dashboard";
    }
  }

  String get iconPath {
    if (this == ActivitiesOption.events) {
      return Images.eventsPng;
    } else if (this == ActivitiesOption.tickets) {
      return Images.ticketsPng;
    } else if (this == ActivitiesOption.favorites) {
      return Images.favoritesPng;
    } else {
      return Images.activitiesDashboardPng;
    }
  }

  bool get isEvents => this == ActivitiesOption.events;
  bool get isTickets => this == ActivitiesOption.tickets;
  bool get isFavorites => this == ActivitiesOption.favorites;
  bool get isDashboard => this == ActivitiesOption.dashboard;
}
