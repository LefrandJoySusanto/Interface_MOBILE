import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/training_event_detail.dart';
import '../Model/training.dart';

const String baseUrl = 'http://172.16.50.50/laravelpelatihan/api';

// ================= EVENT DETAIL =================

Future<EventDetail> fetchEventDetail(String idEvent) async {
  final response = await http.get(
    Uri.parse('$baseUrl/training-events/$idEvent'),
  );

  if (response.statusCode == 200) {
    return EventDetail.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load event detail');
  }
}

// ================= TRAINING LIST =================

Future<List<Training>> fetchTrainings() async {
  final response = await http.get(
    Uri.parse('$baseUrl/trainings'),
  );

  if (response.statusCode == 200) {
    final decoded = jsonDecode(response.body);
    final List list = decoded['data']; // ✅ FIX IS HERE
    return list.map((e) => Training.fromJson(e)).toList();
  } else {
    throw Exception('Failed to load trainings');
  }
}
