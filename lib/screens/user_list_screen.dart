import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  // Controller untuk pencarian
  final TextEditingController _searchController = TextEditingController();

  // Kata kunci pencarian
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    // Listener untuk pencarian real-time
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar User'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          // TextField pencarian
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari nama atau email user...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Daftar user
          Expanded(
            child: Builder(
              builder: (context) {
                // Mengambil state hanya ketika users berubah
                final users = context.select(
                  (UserProvider provider) => provider.users,
                );

                final isLoading = context.select(
                  (UserProvider provider) => provider.isLoading,
                );

                final errorMessage = context.select(
                  (UserProvider provider) => provider.errorMessage,
                );

                // Filter berdasarkan nama atau email
                final filteredUsers = users.where((user) {
                  final name = user.name.toLowerCase();
                  final email = user.email.toLowerCase();

                  return name.contains(_searchQuery) ||
                      email.contains(_searchQuery);
                }).toList();

                // Loading
                if (isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                // Error
                if (errorMessage != null) {
                  return Center(child: Text(errorMessage));
                }

                // Data tidak ditemukan
                if (filteredUsers.isEmpty) {
                  return const Center(child: Text('User tidak ditemukan'));
                }

                // Menampilkan hasil pencarian
                return ListView.builder(
                  itemCount: filteredUsers.length,
                  itemBuilder: (context, index) {
                    final user = filteredUsers[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(user.name[0].toUpperCase()),
                        ),
                        title: Text(
                          user.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(user.email),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
