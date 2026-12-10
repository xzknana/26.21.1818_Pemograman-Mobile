import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiService _apiService;

  UserProvider({ApiService? apiService})
    : _apiService = apiService ?? ApiService();

  List<User> _users = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Flag untuk mengecek apakah data sudah pernah dimuat
  bool _isDataLoaded = false;

  // Getter
  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  bool get isDataLoaded => _isDataLoaded;

  bool get isEmpty => _users.isEmpty && !_isLoading && !hasError;

  // Mengambil data user dengan caching
  Future<void> fetchUsers({bool forceRefresh = false}) async {
    // Jika data sudah tersedia, tidak perlu fetch ulang
    if (_isDataLoaded && !forceRefresh) {
      debugPrint('Menggunakan data cache. Tidak fetch ulang.');
      return;
    }

    // Mencegah request berulang ketika masih loading
    if (_isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      debugPrint('Mengambil data user dari API...');

      _users = await _apiService.getUsers();

      // Tandai bahwa data berhasil dimuat
      _isDataLoaded = true;
      _errorMessage = null;

      debugPrint('Data user berhasil dimuat dan disimpan ke cache.');
    } catch (e) {
      _errorMessage = e.toString();

      debugPrint('Gagal mengambil data user: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Force refresh untuk mengambil data terbaru
  Future<void> forceRefresh() async {
    await fetchUsers(forceRefresh: true);
  }

  // Refresh biasa menggunakan cache jika sudah tersedia
  Future<void> refresh() async {
    await fetchUsers();
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}
