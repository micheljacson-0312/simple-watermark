import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/watermark_settings_provider.dart';
import '../models/watermark_position.dart';
import '../widgets/simple_color_picker.dart';

class WatermarkSettingsScreen extends StatefulWidget {
  const WatermarkSettingsScreen({super.key});

  @override
  State<WatermarkSettingsScreen> createState() => _WatermarkSettingsScreenState();
}

class _WatermarkSettingsScreenState extends State<WatermarkSettingsScreen> {
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _textController.text = context.read<WatermarkSettingsProvider>().config.text ?? "";
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.watch<WatermarkSettingsProvider>();
    final config = settingsProvider.config;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Watermark Settings'),
        actions: [
          TextButton(
            onPressed: () => settingsProvider.reset(),
            child: const Text('Reset'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Text Content'),
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                hintText: 'Enter watermark text',
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => settingsProvider.updateText(val),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Font Size (${config.fontSize.toInt()})'),
            Slider(
              value: config.fontSize,
              min: 10,
              max: 100,
              onChanged: (val) => settingsProvider.updateFontSize(val),
            ),

            _buildSectionTitle('Opacity (${(config.opacity * 100).toInt()}%)'),
            Slider(
              value: config.opacity,
              min: 0.1,
              max: 1.0,
              onChanged: (val) => settingsProvider.updateOpacity(val),
            ),

            _buildSectionTitle('Text Color'),
            SimpleColorPicker(
              selectedColor: config.textColor,
              onColorSelected: (color) => settingsProvider.updateTextColor(color),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Background Color'),
            SimpleColorPicker(
              selectedColor: config.backgroundColor,
              onColorSelected: (color) => settingsProvider.updateBackgroundColor(color),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Position'),
            Wrap(
              spacing: 8.0,
              children: WatermarkPosition.values.map((pos) {
                return ChoiceChip(
                  label: Text(_getPositionName(pos)),
                  selected: config.position == pos,
                  onSelected: (selected) {
                    if (selected) settingsProvider.updatePosition(pos);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
          ),
          onPressed: () => Navigator.pushNamed(context, '/preview'),
          child: const Text('Continue to Preview'),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  String _getPositionName(WatermarkPosition pos) {
    switch (pos) {
      case WatermarkPosition.topLeft: return 'Top Left';
      case WatermarkPosition.topRight: return 'Top Right';
      case WatermarkPosition.center: return 'Center';
      case WatermarkPosition.bottomLeft: return 'Bottom Left';
      case WatermarkPosition.bottomRight: return 'Bottom Right';
    }
  }
}
