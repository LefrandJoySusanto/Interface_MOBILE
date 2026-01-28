import 'package:flutter/material.dart';
import 'package:pelatihan/View/printer_page.dart';
import '../Model/training_event_detail.dart';
import '../Service/training_service.dart';

class EventDetailPage extends StatelessWidget {
  final String idEvent;

  const EventDetailPage({super.key, required this.idEvent});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Detail'),
      ),
      body: FutureBuilder<EventDetail>(
        future: fetchEventDetail(idEvent),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final event = snapshot.data!;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(event),
                      const SizedBox(height: 16),
                      _employeeList(event.employees),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.print),
                    label: const Text('PRINT'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PrinterPage(event: event),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ================= HEADER =================

  Widget _buildHeader(EventDetail event) {
    final status = _calculateStatus(event.tglMulai, event.tglAkhir);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Event Details',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                _statusBadge(status),
              ],
            ),

            const SizedBox(height: 12),

            _infoRow(Icons.confirmation_number, 'Event ID', event.idEvent),
            _infoRow(
              Icons.calendar_today,
              'Dates',
              '${event.tglMulai} - ${event.tglAkhir}',
            ),
            _infoRow(Icons.location_on, 'Location', event.lokasi),
            _infoRow(Icons.person, 'Trainer', event.trainerName),
            _infoRow(
              Icons.group,
              'Total Attendees',
              event.employees.length.toString(),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INFO ROW =================

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey[700]),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black87),
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= STATUS =================

  Widget _statusBadge(String status) {
    final color = _statusColor(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  String _calculateStatus(String start, String end) {
    final now = DateTime.now();
    final startDate = DateTime.parse(start);
    final endDate = DateTime.parse(end);

    if (now.isBefore(startDate)) return 'Scheduled';
    if (now.isAfter(endDate)) return 'Finished';
    return 'Running';
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Scheduled':
        return Colors.green;
      case 'Running':
        return Colors.blue;
      case 'Finished':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  // ================= EMPLOYEES =================

  Widget _employeeList(List<EmployeeDetail> employees) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Participants',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...employees.map(
              (e) => Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(e.name),
              subtitle: Text(e.idEmployee),
            ),
          ),
        ),
      ],
    );
  }
}
