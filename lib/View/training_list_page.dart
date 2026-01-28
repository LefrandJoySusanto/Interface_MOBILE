import 'package:flutter/material.dart';
import '../Model/training_event.dart';
import '../Service/api.dart';
import 'create_event_page.dart';
import 'training_card.dart';
import 'event_detail_page.dart';

class TrainingListScreen extends StatefulWidget {
  const TrainingListScreen({super.key});

  @override
  State<TrainingListScreen> createState() => _TrainingListScreenState();
}

class _TrainingListScreenState extends State<TrainingListScreen> {
  late Future<List<TrainingEvent>> futureEvents;

  @override
  void initState() {
    super.initState();
    futureEvents = ApiService.getTrainingEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Training List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final created = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CreateEventPage(),
                ),
              );

              if (created == true) {
                setState(() {
                  futureEvents = ApiService.getTrainingEvents();
                });
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<List<TrainingEvent>>(
        future: futureEvents,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final events = snapshot.data!;
          if (events.isEmpty) {
            return const Center(child: Text('No training events found'));
          }

          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              return TrainingCard(
                event: events[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EventDetailPage(idEvent: event.idEvent),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
