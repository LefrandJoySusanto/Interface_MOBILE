import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/employee.dart';

const String baseUrl = 'http://172.16.50.50/laravelpelatihan/api';

Future<List<Employee>> fetchEmployees() async {
  final response = await http.get(
    Uri.parse('$baseUrl/employees'),
  );

  if (response.statusCode == 200) {
    final decoded = jsonDecode(response.body);
    final List list = decoded['data'];
    return list.map((e) => Employee.fromJson(e)).toList();
  } else {
    throw Exception('Failed to load employees');
  }
}
