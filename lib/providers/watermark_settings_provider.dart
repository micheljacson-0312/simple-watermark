import 'package:flutter/material.dart';
import '../models/watermark_config.dart';
import '../models/watermark_type.dart';
import '../models/watermark_position.dart';

class WatermarkSettingsProvider extends ChangeNotifier {
  WatermarkConfig _config = WatermarkConfig(
    type: WatermarkType.text,
    text: "Sample Watermark",
    fontSize: 24.0,
    opacity: 0.8,
    textColor: Colors.white,
    backgroundColor: Colors.black45,
    position: WatermarkPosition.center,
  );

  WatermarkConfig get config => _config;

  void updateText(String text) {
    _config = _config.copyWith(text: text);
    notifyListeners();
  }

  void updateFontSize(double size) {
    _config = _config.copyWith(fontSize: size);
    notifyListeners();
  }

  void updateOpacity(double opacity) {
    _config = _config.copyWith(opacity: opacity);
    notifyListeners();
  }

  void updateTextColor(Color color) {
    _config = _config.copyWith(textColor: color);
    notifyListeners();
  }

  void updateBackgroundColor(Color color) {
    _config = _config.copyWith(backgroundColor: color);
    notifyListeners();
  }

  void updatePosition(WatermarkPosition position) {
    _config = _config.copyWith(position: position);
    notifyListeners();
  }

  void reset() {
    _config = WatermarkConfig(
      type: WatermarkType.text,
      text: "Sample Watermark",
      fontSize: 24.0,
      opacity: 0.8,
      textColor: Colors.white,
      backgroundColor: Colors.black45,
      position: WatermarkPosition.center,
    );
    notifyListeners();
  }
}
