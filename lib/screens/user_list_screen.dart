import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import '../models/user.dart';
import 'user_detail_screen.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  // Controller pencarian
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().fetchUsers();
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
        actions: [
          IconButton(
            tooltip: 'Force Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<UserProvider>().forceRefresh();
            },
          ),
        ],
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

          // Loading indicator menggunakan context.select
          Builder(
            builder: (context) {
              final isLoading = context.select<UserProvider, bool>(
                (UserProvider p) => p.isLoading,
              );

              if (isLoading) {
                return const LinearProgressIndicator();
              }

              return const SizedBox.shrink();
            },
          ),

          // Daftar user menggunakan context.select
          Expanded(
            child: Builder(
              builder: (context) {
                final users = context.select<UserProvider, List>(
                  (UserProvider p) => p.users,
                );

                final errorMessage = context.select(
                  (UserProvider p) => p.errorMessage,
                );

                // Filter berdasarkan nama atau email
                final filteredUsers = users.where((user) {
                  final name = user.name.toLowerCase();
                  final email = user.email.toLowerCase();

                  return name.contains(_searchQuery) ||
                      email.contains(_searchQuery);
                }).toList();

                // Menampilkan error
                if (errorMessage != null) {
                  return Center(child: Text(errorMessage));
                }

                // Jika data kosong
                if (filteredUsers.isEmpty) {
                  return const Center(child: Text('User tidak ditemukan'));
                }

                // Menampilkan daftar user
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
                          backgroundColor: Colors.deepPurple,
                          child: Text(
                            user.initial,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text(
                          user.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(user.email),
                        trailing: const Icon(Icons.chevron_right),

                        // Navigasi ke halaman detail user
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return UserDetailScreen(user: user);
                              },
                            ),
                          );
                        },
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
