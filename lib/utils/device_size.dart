import 'package:flutter/material.dart';

extension SizeExtensions on num {
  /// 📏 Height percentage (0.5 = 50% of screen height)
  double toHeightPercent(BuildContext context) {
    return MediaQuery.of(context).size.height * this;
  }

  /// 📏 Width percentage (0.5 = 50% of screen width)
  double toWidthPercent(BuildContext context) {
    return MediaQuery.of(context).size.width * this;
  }

  /// 🔤 Scalable font (based on width)
  double sp(BuildContext context) {
    return MediaQuery.of(context).size.width * (this / 100);
  }

  /// 📐 Radius scaling
  double r(BuildContext context) {
    return MediaQuery.of(context).size.width * (this / 100);
  }
}