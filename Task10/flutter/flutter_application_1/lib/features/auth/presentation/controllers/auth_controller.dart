import 'package:flutter/foundation.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_usecase.dart';

class AuthController extends ChangeNotifier {
  AuthController(this._loginUseCase);
  final LoginUseCase _loginUseCase;

  bool _isLoading = false;
  User? _user;
  String? _error;

  bool get isLoading => _isLoading;
  User? get user => _user;
  String? get error => _error;

  Future<void> login({required String email, required String password}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _loginUseCase(email: email, password: password);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}