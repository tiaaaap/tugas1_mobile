import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// --- PROVIDER ---

final movieListProvider = Provider<List<String>>((ref) {
  return [
    'Avengers Endgame',
    'Iron Man',
    'Thor Ragnarok',
    'Black Panther',
    'Guardians of the Galaxy',
    'Doctor Strange',
  ];
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final filteredMoviesProvider = Provider<List<String>>((ref) {
  final query = ref.watch(searchQueryProvider);
  final movies = ref.watch(movieListProvider);

  if (query.isEmpty) return movies;

  return movies
      .where((m) => m.toLowerCase().contains(query.toLowerCase()))
      .toList();
});

// --- UI ---

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filtered = ref.watch(filteredMoviesProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1F),
      appBar: AppBar(
        title: const Text(
          'Search (Riverpod)',
          style: TextStyle(color: Colors.white), // <-- WARNA PUTIH
        ),
        backgroundColor: const Color(0xFF11182C),
        iconTheme: const IconThemeData(color: Colors.white), // optional
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              onChanged: (value) =>
                  ref.read(searchQueryProvider.notifier).state = value,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                hintText: 'Search movies...',
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1F2937),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Results List
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color(0xFF11182C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(
                        filtered[index],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
