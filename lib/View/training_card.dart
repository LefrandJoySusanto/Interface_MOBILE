import 'package:flutter/material.dart';
import '../Model/training_event.dart';

class TrainingCard extends StatelessWidget {
  final TrainingEvent event;
  final VoidCallback onTap;



  const TrainingCard({
    super.key,
    required this.event,
    required this.onTap,
  });

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'scheduled':
        return Colors.green;
      case 'running':
        return Colors.blue;
      case 'finished':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = event.statusEvent;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title & Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      event.trainingName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _statusColor(status),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 10),

              // Date
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16),
                  const SizedBox(width: 8),
                  Text('${event.tglMulai} - ${event.tglAkhir}'),
                ],
              ),
              const SizedBox(height: 6),

              // Location
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16),
                  const SizedBox(width: 8),
                  Text(event.lokasi),
                ],
              ),

              const Divider(height: 20),

              // Footer Info
              Row(
                children: [
                  const Icon(Icons.badge, size: 16),
                  const SizedBox(width: 6),
                  Text('Event ID: ${event.idEvent}'),
                  const SizedBox(width: 16),
                  const Icon(Icons.people, size: 16),
                  const SizedBox(width: 6),
                  Text('Attendees: ${event.totalKaryawan}'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
