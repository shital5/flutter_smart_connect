import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {

  Future<Map<String, dynamic>> getDeviceStatus() async {

    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/todos/1'),
    );

    return jsonDecode(response.body);
  }
}