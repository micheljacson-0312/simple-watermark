import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/watermark_provider.dart';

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
    _textController.text = context.read<WatermarkProvider>().config.text ?? "";
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WatermarkProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Watermark Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              decoration: const InputDecoration(labelText: 'Watermark Text'),
              onChanged: (val) {
                provider.updateConfig(provider.config.copyWith(text: val));
              },
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/preview');
              },
              child: const Text('Preview'),
            ),
          ],
        ),
      ),
    );
  }
}
