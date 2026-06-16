import 'dart:convert';
import 'package:http/http.dart' as http;
import 'person_model.dart';

class ApiService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _apiKey = 'b88736a965cd27b291b37d06bcdbccc1';

  // Fetch Popular People
  Future<List<Person>> fetchPopularPeople() async {
    final url = Uri.parse('$_baseUrl/person/popular?api_key=$_apiKey');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final popularPeopleResponse = PopularPeopleResponse.fromJson(data);
        return popularPeopleResponse.results;
      } else {
        throw Exception(
          'Failed to load popular people: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error occurred while fetching data: $e');
    }
  }
}
