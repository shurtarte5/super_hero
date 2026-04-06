import 'package:flutter/material.dart';
import 'package:super_hero/data/model/superhero_detail_response.dart';
import 'package:super_hero/data/model/superhero_response.dart';
import 'package:super_hero/data/repository.dart';

class SuperheroSearchScreen extends StatefulWidget {
  const SuperheroSearchScreen({super.key});

  @override
  State<SuperheroSearchScreen> createState() => _SuperheroSearchScreenState();
}

//https://www.superheroapi.com/api.php/fd6adf298bc4e941db475a2c94211d40/1

class _SuperheroSearchScreenState extends State<SuperheroSearchScreen> {
  Future<SuperheroResponse?>? _superHeroInfo;
  Repository repository = Repository();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SuperHero search")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Busca un superheroe",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (text) {
                setState(() {
                  _superHeroInfo = repository.fetshSuperHeroInfo(text);
                });
              },
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: _superHeroInfo,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                } else if (snapshot.hasData) {
                  var superHeroList = snapshot.data?.result;
                  if (superHeroList == null || superHeroList.isEmpty) {
                    return Center(child: Text("No se encontraron resultados"));
                  }
                  return ListView.builder(
                    itemCount: superHeroList.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(superHeroList[index].name),
                      );
                    },
                  );
                } else {
                  return Center(child: Text("No hay resultado"));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
