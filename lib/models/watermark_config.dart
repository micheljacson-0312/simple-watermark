import 'package:flutter/material.dart';
import 'watermark_type.dart';
import 'watermark_position.dart';

class WatermarkConfig {
  final WatermarkType type;
  final String? text;
  final String? imagePath;
  final double opacity;
  final double fontSize;
  final Color textColor;
  final Color backgroundColor;
  final WatermarkPosition position;
  final double rotation;

  WatermarkConfig({
    required this.type,
    this.text,
    this.imagePath,
    this.opacity = 1.0,
    this.fontSize = 20.0,
    this.textColor = Colors.white,
    this.backgroundColor = Colors.transparent,
    this.position = WatermarkPosition.center,
    this.rotation = 0.0,
  });

  WatermarkConfig copyWith({
    WatermarkType? type,
    String? text,
    String? imagePath,
    double? opacity,
    double? fontSize,
    Color? textColor,
    Color? backgroundColor,
    WatermarkPosition? position,
    double? rotation,
  }) {
    return WatermarkConfig(
      type: type ?? this.type,
      text: text ?? this.text,
      imagePath: imagePath ?? this.imagePath,
      opacity: opacity ?? this.opacity,
      fontSize: fontSize ?? this.fontSize,
      textColor: textColor ?? this.textColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      position: position ?? this.position,
      rotation: rotation ?? this.rotation,
    );
  }
}
