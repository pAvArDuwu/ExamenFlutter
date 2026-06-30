import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiService {

  final String baseUrl = 'https://api.escuelajs.co/api/v1';
  final _storage = const FlutterSecureStorage();

  Future<String?> getToken() async{
    return await _storage.read(key:'auth_token');
  }

  Future<Map<String, String>>_getHeaders() async{
    String? token= await getToken();
    return{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if(token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future <http.Response> get(String endpoint) async{
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = await _getHeaders();
    return await http.get(url, headers: headers);
  }
  Future <void> saveToken(String token)async {
    await _storage.write(key: 'auth_token', value: token);
  }
  Future <void> deleteToken()async {
    await _storage.delete(key: 'auth_token');
  }
}
