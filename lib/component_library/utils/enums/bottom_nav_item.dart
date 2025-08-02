import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';

enum BottomNavItem {
  home,
  calendar,
  community,
  notification,
  profile;

  String get name {
    if (this == BottomNavItem.home) {
      return "Home";
    } else if (this == BottomNavItem.calendar) {
      return "Calendar";
    } else if (this == BottomNavItem.community) {
      return "";
    } else if (this == BottomNavItem.notification) {
      return "Notifications";
    } else {
      return "Profile";
    }
  }

  String get iconPath {
    if (this == BottomNavItem.home) {
      return Images.navHome;
    } else if (this == BottomNavItem.calendar) {
      return Images.navCalendar;
    } else if (this == BottomNavItem.community) {
      return Images.addImg;
    } else if (this == BottomNavItem.notification) {
      return Images.navNotification;
    } else {
      return Images.navProfile;
    }
  }

  bool get isHome => this == BottomNavItem.home;
  bool get isCalendar => this == BottomNavItem.calendar;
  bool get isCommunity => this == BottomNavItem.community;
  bool get isNotifications => this == BottomNavItem.notification;
  bool get isProfile => this == BottomNavItem.profile;
}




enum JobBottomNavItem {
  vacancy,
  school,
  validation,
  saved;


  String get name {
    if (this == JobBottomNavItem.vacancy) {
      return "Vacancy";
    } else if (this == JobBottomNavItem.school) {
      return "School";
    } else if (this == JobBottomNavItem.validation) {
      return "Validation";
    } else {
      return "Saved";
    }
  }

  String get iconPath {
    if (this == JobBottomNavItem.vacancy) {
      return Images.vacancy;
    } else if (this == JobBottomNavItem.school) {
      return Images.school;
    } else if (this == JobBottomNavItem.validation) {
      return Images.validation;
    } else {
      return Images.saved;
    }
  }

  bool get isVacancy => this == JobBottomNavItem.vacancy;
  bool get isSchool => this == JobBottomNavItem.school;
  bool get isValidation => this == JobBottomNavItem.validation;
  bool get isSaved => this == JobBottomNavItem.saved;
}


enum LaborMarketBottomNavItem {
  trending,
  statistics,
  jobInsight;



  String get name {
    if (this == LaborMarketBottomNavItem.trending) {
      return "Trending";
    } else if (this == LaborMarketBottomNavItem.statistics) {
      return "Statistics";
    } else {
      return "Job Insight";
    }
  }

  String get iconPath {
    if (this == LaborMarketBottomNavItem.trending) {
      return Images.jobTrending;
    } else if (this == LaborMarketBottomNavItem.statistics) {
      return Images.statistics;

    } else {
      return Images.jobInsight;
    }
  }

  bool get isTrending => this == LaborMarketBottomNavItem.trending;
  bool get isStatistics => this == LaborMarketBottomNavItem.statistics;
  bool get isJobInsight => this == LaborMarketBottomNavItem.jobInsight;

}

enum HealthBottomNavItem {
  healthSystem,
  healthResources,
  firstAid,
  socialService;



  String get name {
    if (this == HealthBottomNavItem.healthSystem) {
      return "Health System";
    } else if (this == HealthBottomNavItem.healthResources) {
      return "Health Resources";
    }
    else if (this == HealthBottomNavItem.firstAid) {
      return "First Aid";
    }
    else {
      return "Social Service";
    }
  }

  String get iconPath {
    if (this == HealthBottomNavItem.healthSystem) {
      return Images.healthSystem;
    } else if (this == HealthBottomNavItem.healthResources) {
      return Images.healthResources;

    } else if (this == HealthBottomNavItem.firstAid) {
      return Images.firstAid;

    }
    else {
      return Images.socialService;
    }
  }

  bool get isHealthSystem => this == HealthBottomNavItem.healthSystem;
  bool get isHealthResources => this == HealthBottomNavItem.healthSystem;
  bool get isFirstAid => this == HealthBottomNavItem.firstAid;
  bool get isSocialService => this == HealthBottomNavItem.socialService;

}

enum ActivitiesBottomNavItem {
  events,
  tickets,
  favorites,
  dashboard;



  String get name {
    if (this == ActivitiesBottomNavItem.events) {
      return "Events";
    } else if (this == ActivitiesBottomNavItem.tickets) {
      return "Tickets";
    }
    else if (this == ActivitiesBottomNavItem.favorites) {
      return "Favorites";
    }
    else {
      return "Dashboard";
    }
  }

  String get iconPath {
    if (this == ActivitiesBottomNavItem.events) {
      return Images.eventsNav;
    } else if (this == ActivitiesBottomNavItem.tickets) {
      return Images.ticketsNav;

    } else if (this == ActivitiesBottomNavItem.favorites) {
      return Images.favoritesNav;

    }
    else {
      return Images.dashboardNav;
    }
  }

  bool get isEvents => this == ActivitiesBottomNavItem.events;
  bool get isTickets => this == ActivitiesBottomNavItem.tickets;
  bool get isFavorites => this == ActivitiesBottomNavItem.favorites;
  bool get isDashboard => this == ActivitiesBottomNavItem.dashboard;

}