import 'model/superhero_response.dart';

abstract class Repository {
  Future<SuperheroResponse> fetchSuperheroInfo(String name);
}
