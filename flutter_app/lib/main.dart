import 'package:flutter/material.dart';

import 'core_bridge/core_bridge.dart';

void main() {
  runApp(const CoreDemoApp());
}

class CoreDemoApp extends StatelessWidget {
  const CoreDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final result = coreAdd(20, 22);

    return MaterialApp(
      title: 'CDH Flutter Rust',
      home: Scaffold(
        appBar: AppBar(title: const Text('CDH Flutter Rust')),
        body: Center(
          child: Text('20 + 22 = $result'),
        ),
      ),
    );
  }
}
