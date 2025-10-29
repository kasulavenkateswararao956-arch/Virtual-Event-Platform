import 'package:flutter/material.dart';

class NetworkingLoungeScreen extends StatelessWidget {
  const NetworkingLoungeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final attendees = const ['Alice', 'Bob', 'Charlie', 'Dana'];
    return Scaffold(
      appBar: AppBar(title: const Text('Networking Lounge')),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: attendees.length,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (_, i) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(attendees[i]),
                trailing: TextButton(onPressed: () {}, child: const Text('Connect')),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(hintText: 'Say hello...', border: OutlineInputBorder()),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: () {}, child: const Text('Send')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
