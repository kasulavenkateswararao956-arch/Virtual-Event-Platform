import 'package:flutter/material.dart';

class AgendaScreen extends StatelessWidget {
  const AgendaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const [
      ['09:00', 'Keynote: The Future of Flutter'],
      ['10:00', 'Dart Null Safety Deep Dive'],
      ['11:00', 'State Management Panel'],
      ['12:00', 'Break'],
      ['12:30', 'Workshops'],
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Agenda')),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (_, i) => ListTile(
          leading: Text(items[i][0], style: const TextStyle(fontWeight: FontWeight.bold)),
          title: Text(items[i][1]),
        ),
      ),
    );
  }
}
