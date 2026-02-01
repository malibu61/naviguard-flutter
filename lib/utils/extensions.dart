import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String toFormattedString() {
    return DateFormat('dd.MM.yyyy HH:mm').format(this);
  }
  
  String toTimeString() {
    return DateFormat('HH:mm').format(this);
  }
  
  String toDateString() {
    return DateFormat('dd.MM.yyyy').format(this);
  }
}

extension DoubleExtensions on double {
  String toDistanceString() {
    return '${toStringAsFixed(2)} NM';
  }
  
  String toSpeedString() {
    return '${toStringAsFixed(1)} knots';
  }
  
  String toHeadingString() {
    return '${toStringAsFixed(0)}°';
  }
  
  String toTimeString() {
    final hours = floor();
    final minutes = ((this - hours) * 60).round();
    return '${hours}h ${minutes}m';
  }
  
  String toNauticalMiles() {
    return '${toStringAsFixed(2)} NM';
  }
  
  String toKnots() {
    return '${toStringAsFixed(1)} kn';
  }
  
  String toDegrees() {
    return '${toStringAsFixed(0)}°';
  }
}

extension ColorExtensions on Color {
  Color darken([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final darkened = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return darkened.toColor();
  }
  
  Color lighten([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final lightened = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return lightened.toColor();
  }
}
