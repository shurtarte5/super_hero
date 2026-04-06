import 'dart:convert';

import 'package:super_hero/data/model/superhero_response.dart';
import 'package:http/http.dart' as http;

class Repository {
  Future<SuperheroResponse?> fetshSuperHeroInfo(String name) async {
    final response = await http.get(
      Uri.parse(
        "https://www.superheroapi.com/api.php/fd6adf298bc4e941db475a2c94211d40/search/$name",
      ),
    );

    if (response.statusCode == 200) {
      var decodedJson = jsonDecode(response.body);
      SuperheroResponse superHeroResponse = SuperheroResponse.fromJson(
        decodedJson,
      );
      return superHeroResponse;
    } else {
      return null;
    }
  }
}
