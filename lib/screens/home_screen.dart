import 'package:flutter/material.dart';
import '../models/event.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<Event> get _events => [
        Event(
          id: '1',
          title: 'Flutter Global Summit',
          description: 'Deep-dive sessions, live Q&A, and hands-on labs.',
          date: DateTime(2025, 11, 10, 9, 0),
          location: 'Online',
          isLive: true,
        ),
        Event(
          id: '2',
          title: 'Dart Conf',
          description: 'Everything Dart: language updates and tooling.',
          date: DateTime(2025, 12, 2, 10, 0),
          location: 'Online',
        ),
        Event(
          id: '3',
          title: 'Cloud Tech Expo',
          description: 'Scaling microservices and k8s best practices.',
          date: DateTime(2026, 1, 15, 11, 0),
          location: 'Online',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Text('Virtual Event Platform', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
            ListTile(
              leading: const Icon(Icons.video_call),
              title: const Text('Live Stream'),
              onTap: () => Navigator.pushNamed(context, '/live'),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Networking Lounge'),
              onTap: () => Navigator.pushNamed(context, '/networking'),
            ),
            ListTile(
              leading: const Icon(Icons.event_note),
              title: const Text('Agenda'),
              onTap: () => Navigator.pushNamed(context, '/agenda'),
            ),
            ListTile(
              leading: const Icon(Icons.confirmation_number),
              title: const Text('Tickets'),
              onTap: () => Navigator.pushNamed(context, '/tickets'),
            ),
          ],
        ),
      ),
      body: ListView.separated(
        itemCount: _events.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (context, index) {
          final e = _events[index];
          return ListTile(
            title: Text(e.title),
            subtitle: Text(e.description),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${e.date.toLocal()}'.split('.').first),
                if (e.isLive)
                  const Text('LIVE', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              ],
            ),
            onTap: () => Navigator.pushNamed(context, '/eventDetail', arguments: e),
          );
        },
      ),
    );
  }
}
