import 'dart:convert';
import 'package:http/http.dart' as http;

const String baseUrl = 'http://172.16.50.50/laravelpelatihan/api';

Future<void> createTrainingEvent({
  required String idEvent,
  required String idTraining,
  required String idTrainer,
  required String location,
  required DateTime start,
  required DateTime end,
  required List<String> employees,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/training-events'),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
    body: jsonEncode({
      'id_event': idEvent,
      'id_training': idTraining,
      'id_trainer': idTrainer,
      'tgl_mulai': start.toIso8601String().substring(0, 10),
      'tgl_akhir': end.toIso8601String().substring(0, 10),
      'lokasi': location,
      'employees': employees
          .map((id) => {'id_employee': id})
          .toList(),
    }),
  );

  if (response.statusCode != 201) {
    print(response.body);
    throw Exception('Failed to create training event');
  }
}
