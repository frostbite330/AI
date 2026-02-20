import 'package:flutter/material.dart';

class ToolsOverview extends StatelessWidget {
  const ToolsOverview({super.key});

  static const tools = [
    'Image Analyzer',
    'PDF Summarizer',
    'Code Generator',
    'Homework Helper',
    'Resume Builder',
    'Daily Planner',
    'QR Scanner',
    'File Viewer',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Tools')),
      body: ListView(
        children: tools
            .map((tool) => Card(
                  child: ListTile(
                    title: Text(tool),
                    subtitle: const Text('Backed by AI + secure APIs'),
                  ),
                ))
            .toList(),
      ),
    );
  }
}
