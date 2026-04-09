import 'package:flutter/material.dart';
import 'package:super_hero/core/network/api_error.dart';
import 'package:super_hero/data/model/superhero_response.dart';
import 'package:super_hero/data/repository.dart';
import 'package:super_hero/data/repository_impl.dart';

class SuperheroSearchScreen extends StatefulWidget {
  const SuperheroSearchScreen({super.key});

  @override
  State<SuperheroSearchScreen> createState() => _SuperheroSearchScreenState();
}

class _SuperheroSearchScreenState extends State<SuperheroSearchScreen> {
 final Repository _repository = RepositoryImpl();

  Future<SuperheroResponse>? _searchFuture;
  final TextEditingController _controller = TextEditingController();

  void _searchSuperhero(String name) {
    if (name.trim().isEmpty) {
      setState(() {
        _searchFuture = null;
      });
      return;
    }

    setState(() {
      _searchFuture = _repository.fetchSuperheroInfo(name.trim());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Superhero Search'),
      ),
      body: Column(
        children: [
          // Search field
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Buscar superhéroe...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
              ),
              onChanged: _searchSuperhero,
            ),
          ),

          // Results
          Expanded(
            child: _buildResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_searchFuture == null) {
      return const Center(
        child: Text('Busca un superhéroe'),
      );
    }

    return FutureBuilder<SuperheroResponse>(
      future: _searchFuture,
      builder: (context, snapshot) {
        // Loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // Error state - MEJORADO con Dio
        if (snapshot.hasError) {
          final error = snapshot.error;
          String errorMessage = 'Error desconocido';

          // Mostrar mensaje específico según el tipo de error
          if (error is ApiError) {
            errorMessage = error.message;
          }

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                Text(
                  errorMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => _searchSuperhero(_controller.text),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }

        // Success state
        if (snapshot.hasData) {
          final response = snapshot.data!;

          // No results
          if (response.response == 'error' || response.result.isEmpty) {
            return const Center(
              child: Text('No se encontraron superhéroes'),
            );
          }

          // Display results
          return ListView.builder(
            itemCount: response.result.length,
            itemBuilder: (context, index) {
              final hero = response.result[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(hero.url),
                ),
                title: Text(hero.name),
                subtitle: Text(hero.realName),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to detail screen
                  // Navigator.push(...)
                },
              );
            },
          );
        }

        return const Center(
          child: Text('Sin datos'),
        );
      },
    );
  }
}