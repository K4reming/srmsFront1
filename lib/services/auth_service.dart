import '../models/user_role.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  static AuthService get instance => _instance;
  AuthService._internal();

  String? _currentUsername;
  UserRole? _currentUserRole;
  String? _currentUserName;
  bool _isLoggedIn = false;

  // Getters
  String? get currentUsername => _currentUsername;
  UserRole? get currentUserRole => _currentUserRole;
  String? get currentUserName => _currentUserName;
  bool get isLoggedIn => _isLoggedIn;

  // Login method
  Future<void> login({
    required String username,
    required UserRole role,
    required String name,
  }) async {
    _currentUsername = username;
    _currentUserRole = role;
    _currentUserName = name;
    _isLoggedIn = true;
  }

  // Logout method
  Future<void> logout() async {
    _currentUsername = null;
    _currentUserRole = null;
    _currentUserName = null;
    _isLoggedIn = false;
  }

  // Check if user has access to a specific role card
  bool hasAccessToRoleCard(String roleCardId) {
    if (!_isLoggedIn || _currentUserRole == null) return false;
    return _currentUserRole!.allowedRoleCards.contains(roleCardId);
  }

  // Get allowed role cards for current user
  List<String> getAllowedRoleCards() {
    if (!_isLoggedIn || _currentUserRole == null) return [];
    return _currentUserRole!.allowedRoleCards;
  }
}
