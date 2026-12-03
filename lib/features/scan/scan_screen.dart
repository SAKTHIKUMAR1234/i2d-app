import 'package:flutter/material.dart';

/// Placeholder for the document scanning screen. No camera support yet.
class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan')),
      body: const Center(child: Text('Scan documents')),
    );
  }
}
