
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension StringExtensions on int{
  convertToStringWithComma(){
    final formatter = NumberFormat('#,##0');
    return formatter.format(this);
  }
}

extension StringExtensionsDouble on double{
  convertToStringWithComma(){
    final formatter = NumberFormat('#,##0.00');
    return formatter.format(this);
  }
}

// Extend Widget to add padding easily
extension WidgetPaddingExtension on Widget {
  Widget withPadding([double value = 8.0]) {
    return Padding(
      padding: EdgeInsets.all(value),
      child: this,
    );
  }
}
