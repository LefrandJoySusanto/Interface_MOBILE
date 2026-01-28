import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/training_event.dart';
import '../Model/training_event_detail.dart';

class ApiService {
  static const String baseUrl = 'http://172.16.50.50/laravelpelatihan/api';

  static Future<List<TrainingEvent>> getTrainingEvents() async {
    final response = await http.get(
      Uri.parse('$baseUrl/training-events'),
      headers: {
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => TrainingEvent.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load training events');
    }
  }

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
}
