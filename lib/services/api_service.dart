import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo_model.dart';
import '../constants/api_constants.dart';

class AmiiboApiService {
  Future<List<Amiibo>> fetchAmiiboList() async {
    final response = await http.get(Uri.parse(ApiConstants.amiiboList));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic> amiiboJson = data['amiibo'];

      return amiiboJson.map((json) => Amiibo.fromJson(json)).toList();
    } else {
      throw Exception(
        'Failed to load Amiibo list. Status Code: ${response.statusCode}',
      );
    }
  }
}
