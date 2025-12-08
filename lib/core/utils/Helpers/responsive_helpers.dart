import 'package:flutter/material.dart';

class ResponsiveHelper {
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double getResponsiveWidth(BuildContext context, double width) {
    if (getScreenWidth(context) < 600) {
      return width * 0.8;  // For mobile screens
    } else if (getScreenWidth(context) >= 600 && getScreenWidth(context) < 1200) {
      return width * 0.9;  // For tablets
    } else {
      return width * 1.0;  // For desktops
    }
  }

  static double getResponsiveHeight(BuildContext context, double height) {
    if (getScreenHeight(context) < 600) {
      return height * 0.8;  // For mobile screens
    } else if (getScreenHeight(context) >= 600 && getScreenHeight(context) < 1200) {
      return height * 0.9;  // For tablets
    } else {
      return height * 1.0;  // For desktops
    }
  }

  static double getResponsiveFontSize(BuildContext context, double fontSize) {
    if (getScreenWidth(context) < 600) {
      return fontSize * 0.9;  // Smaller font size on mobile
    } else if (getScreenWidth(context) >= 600 && getScreenWidth(context) < 1200) {
      return fontSize * 1.1;  // Larger font size on tablets
    } else {
      return fontSize * 1.2;  // Even larger font size on desktop
    }
  }
}
