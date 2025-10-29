import 'package:flutter/material.dart';

class LiveStreamScreen extends StatelessWidget {
  const LiveStreamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Stream')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.videocam, size: 80, color: Colors.indigo),
            const SizedBox(height: 12),
            const Text('Live stream will appear here.'),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: () {}, child: const Text('Start/Join')),
          ],
        ),
      ),
    );
  }
}
