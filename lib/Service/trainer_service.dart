import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/trainer.dart';

const String baseUrl = 'http://172.16.50.50/laravelpelatihan/api';

Future<List<Trainer>> fetchTrainers() async {
  final response = await http.get(
    Uri.parse('$baseUrl/trainers'),
    headers: {'Accept': 'application/json'},
  );

  if (response.statusCode == 200) {
    final body = jsonDecode(response.body);
    final List list = body['data'];
    return list.map((e) => Trainer.fromJson(e)).toList();
  } else {
    throw Exception('Failed to load trainers');
  }
}
