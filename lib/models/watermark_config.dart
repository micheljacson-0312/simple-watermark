import 'package:flutter/material.dart';
import 'watermark_type.dart';

class WatermarkConfig {
  final WatermarkType type;
  final String? text;
  final String? imagePath;
  final double opacity;
  final double size;
  final Color color;
  final Offset position;
  final double rotation;

  WatermarkConfig({
    required this.type,
    this.text,
    this.imagePath,
    this.opacity = 1.0,
    this.size = 20.0,
    this.color = Colors.white,
    this.position = Offset.zero,
    this.rotation = 0.0,
  });

  WatermarkConfig copyWith({
    WatermarkType? type,
    String? text,
    String? imagePath,
    double? opacity,
    double? size,
    Color? color,
    Offset? position,
    double? rotation,
  }) {
    return WatermarkConfig(
      type: type ?? this.type,
      text: text ?? this.text,
      imagePath: imagePath ?? this.imagePath,
      opacity: opacity ?? this.opacity,
      size: size ?? this.size,
      color: color ?? this.color,
      position: position ?? this.position,
      rotation: rotation ?? this.rotation,
    );
  }
}
