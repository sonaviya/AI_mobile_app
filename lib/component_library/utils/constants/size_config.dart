import 'package:flutter/material.dart';

/// Size Configurations
///
/// This class is used to get the size of screens.

class SizeConfig {
  static MediaQueryData? _mediaQueryData;
  static double? screenWidth;
  static double? screenHeight;
  static double? defaultSize;
  static Orientation? orientation;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData!.size.width;
    screenHeight = _mediaQueryData!.size.height;
    orientation = _mediaQueryData!.orientation;
  }
}

/// Screen Height
///
/// This class is used to get the Proportionate Height as per screen size.

// Get the proportionate height as per screen size
double getProportionateScreenHeight(double inputHeight) {
  double? screenHeight = SizeConfig.screenHeight;
  // 812 is the layout height that designer use
  return (inputHeight / 812.0) * screenHeight!;
}

/// Screen Width
///
/// This class is used to get the Proportionate Width as per screen size.

// Get the proportionate height as per screen size
double getProportionateScreenWidth(double inputWidth) {
  double? screenWidth = SizeConfig.screenWidth;
  // 375 is the layout width that designer use
  return (inputWidth / 375.0) * screenWidth!;
}

/// Calculate Screen Width
///
/// This class is used to calculate Width as per screen size.

double calculateScreenWidth(BuildContext context) {
  return MediaQuery.of(context).size.width > 1000
      ? MediaQuery.of(context).size.width * .28
      : MediaQuery.of(context).size.width > 750
      ? MediaQuery.of(context).size.width * .18
      : MediaQuery.of(context).size.width > 550
      ? MediaQuery.of(context).size.width * .08
      : 0;
}

bool isSmallScreen(BuildContext context) {
  return MediaQuery.of(context).size.width < 800;
}

bool isLargeScreen(BuildContext context) {
  return MediaQuery.of(context).size.width > 1200;
}

bool isMediumScreen(BuildContext context) {
  return MediaQuery.of(context).size.width >= 800 &&
      MediaQuery.of(context).size.width <= 1200;
}

/// Large Form Size
///
/// This class is used to calculate Large Form Size (WEB Page).

double largeFormSizeConfig(BuildContext context) {
  return MediaQuery.of(context).size.width > 1000
      ? MediaQuery.of(context).size.width * .22
      : MediaQuery.of(context).size.width > 750
      ? MediaQuery.of(context).size.width * .12
      : MediaQuery.of(context).size.width > 550
      ? MediaQuery.of(context).size.width * .05
      : 0;
}

/// Small Form Size
///
/// This class is used to calculate Small Form Size (Mobile Page).

///small form size config
double smallFormSizeConfig(BuildContext context) {
  return MediaQuery.of(context).size.width > 1200
      ? MediaQuery.of(context).size.width * .4
      : MediaQuery.of(context).size.width > 1000
      ? MediaQuery.of(context).size.width * .5
      : MediaQuery.of(context).size.width > 800
      ? MediaQuery.of(context).size.width * .6
      : MediaQuery.of(context).size.width > 600
      ? MediaQuery.of(context).size.width * .75
      : MediaQuery.of(context).size.width > 450
      ? MediaQuery.of(context).size.width * .85
      : MediaQuery.of(context).size.width;
}

/// Padding for Pop Ups
///
/// This class is used to calculate Padding for pop ups according to screen size.

///small form size config
double paddingForPopUpsAccordingToScreenSize(BuildContext context) {
  return MediaQuery.of(context).size.width > 1200
      ? MediaQuery.of(context).size.width * .33
      : MediaQuery.of(context).size.width > 1000
      ? MediaQuery.of(context).size.width * .29
      : MediaQuery.of(context).size.width > 800
      ? MediaQuery.of(context).size.width * .24
      : MediaQuery.of(context).size.width > 600
      ? MediaQuery.of(context).size.width * .19
      : MediaQuery.of(context).size.width > 450
      ? MediaQuery.of(context).size.width * .1
      : MediaQuery.of(context).size.width * .01;
}

/// Large Size Width
///
/// This class is used to calculate Large Size Width of screen (WEB Page).
double largeSizeScreenWidthConfig(BuildContext context) {
  return MediaQuery.of(context).size.width > 1200
      ? MediaQuery.of(context).size.width * .35
      : MediaQuery.of(context).size.width > 1000
      ? MediaQuery.of(context).size.width * .45
      : MediaQuery.of(context).size.width > 800
      ? MediaQuery.of(context).size.width * .55
      : MediaQuery.of(context).size.width > 600
      ? MediaQuery.of(context).size.width * .7
      : MediaQuery.of(context).size.width > 400
      ? MediaQuery.of(context).size.width * .8
      : MediaQuery.of(context).size.width;
}
