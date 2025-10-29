import 'package:flutter/material.dart';
import '../models/event.dart';

class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final event = ModalRoute.of(context)!.settings.arguments as Event?;

    return Scaffold(
      appBar: AppBar(title: Text(event?.title ?? 'Event Detail')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: event == null
            ? const Center(child: Text('No event provided'))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.title, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text('${event.date.toLocal()}'.split('.').first),
                  const SizedBox(height: 8),
                  Text('Location: ${event.location}'),
                  const SizedBox(height: 16),
                  Text(event.description),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.confirmation_number),
                          label: const Text('Register'),
                          onPressed: () => Navigator.pushNamed(context, '/tickets'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.video_call),
                          label: const Text('Join Live'),
                          onPressed: event.isLive ? () => Navigator.pushNamed(context, '/live') : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.people),
                    label: const Text('Networking Lounge'),
                    onPressed: () => Navigator.pushNamed(context, '/networking'),
                  ),
                ],
              ),
      ),
    );
  }
}
