import 'package:flutter/material.dart';

import '../models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail User'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profil User
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.deepPurple,
                    child: Text(
                      user.initial,
                      style: const TextStyle(
                        fontSize: 35,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('@${user.username}'),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Informasi Kontak
            _buildSection('Informasi Kontak', [
              _buildItem('ID', user.id.toString()),
              _buildItem('Email', user.email),
              _buildItem('Phone', user.phone),
              _buildItem('Website', user.website),
            ]),

            const SizedBox(height: 20),

            // Informasi Alamat
            _buildSection('Informasi Alamat', [
              _buildItem('Street', user.address.street),
              _buildItem('Suite', user.address.suite),
              _buildItem('City', user.address.city),
              _buildItem('Zipcode', user.address.zipcode),
            ]),

            const SizedBox(height: 20),

            // Informasi Geo
            _buildSection('Lokasi Geo', [
              _buildItem('Latitude', user.address.geo.lat),
              _buildItem('Longitude', user.address.geo.lng),
            ]),

            const SizedBox(height: 20),

            // Informasi Perusahaan
            _buildSection('Informasi Perusahaan', [
              _buildItem('Nama', user.company.name),
              _buildItem('Catch Phrase', user.company.catchPhrase),
              _buildItem('Business', user.company.bs),
            ]),
          ],
        ),
      ),
    );
  }

  /// Widget untuk membuat section.
  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: children),
          ),
        ),
      ],
    );
  }

  /// Widget untuk menampilkan item informasi.
  Widget _buildItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(flex: 3, child: Text(value)),
        ],
      ),
    );
  }
}
