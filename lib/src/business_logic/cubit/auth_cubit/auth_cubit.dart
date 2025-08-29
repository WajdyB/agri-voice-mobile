import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:agri_voice/src/data/models/user.dart';
import 'package:agri_voice/src/constants/app_constants.dart';

// Events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class CheckAuthStatus extends AuthEvent {}

class Login extends AuthEvent {
  final String email;
  final String password;

  const Login({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class Logout extends AuthEvent {}

class MockLogin extends AuthEvent {}

// States
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final User user;

  const AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

class AuthUnauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

// Cubit
class AuthCubit extends Cubit<AuthEvent, AuthState> {
  final FlutterSecureStorage _storage;
  
  AuthCubit({FlutterSecureStorage? storage}) 
      : _storage = storage ?? const FlutterSecureStorage(),
        super(AuthInitial());

  @override
  Stream<AuthState> mapEventToState(AuthEvent event) async* {
    if (event is CheckAuthStatus) {
      yield* _mapCheckAuthStatusToState();
    } else if (event is Login) {
      yield* _mapLoginToState(event);
    } else if (event is MockLogin) {
      yield* _mapMockLoginToState();
    } else if (event is Logout) {
      yield* _mapLogoutToState();
    }
  }

  Stream<AuthState> _mapCheckAuthStatusToState() async* {
    yield AuthLoading();
    
    try {
      final isLoggedIn = await _storage.read(key: AppConstants.isLoggedInKey);
      final userProfile = await _storage.read(key: AppConstants.userProfileKey);
      
      if (isLoggedIn == 'true' && userProfile != null) {
        final user = User.fromJson(Map<String, dynamic>.from(
          Map.fromEntries(userProfile.split('&').map((e) {
            final parts = e.split('=');
            return MapEntry(parts[0], parts[1]);
          }))
        ));
        yield AuthAuthenticated(user);
      } else {
        yield AuthUnauthenticated();
      }
    } catch (e) {
      yield AuthError('Error checking authentication status: $e');
    }
  }

  Stream<AuthState> _mapLoginToState(Login event) async* {
    yield AuthLoading();
    
    try {
      // Mock login - in real app, this would validate credentials
      if (event.email.isNotEmpty && event.password.isNotEmpty) {
        final user = User(
          id: '1',
          name: AppConstants.mockUserName,
          cooperativeName: AppConstants.mockCooperativeName,
          email: event.email,
          createdAt: DateTime.now(),
        );
        
        // Store user data
        await _storage.write(key: AppConstants.isLoggedInKey, value: 'true');
        await _storage.write(key: AppConstants.userProfileKey, value: user.toJson().toString());
        
        yield AuthAuthenticated(user);
      } else {
        yield const AuthError('Please enter valid credentials');
      }
    } catch (e) {
      yield AuthError('Login failed: $e');
    }
  }

  Stream<AuthState> _mapMockLoginToState() async* {
    yield AuthLoading();
    
    try {
      // Create mock user for demo
      final user = User(
        id: '1',
        name: AppConstants.mockUserName,
        cooperativeName: AppConstants.mockCooperativeName,
        email: 'marie.dupont@agri-voice.fr',
        createdAt: DateTime.now(),
      );
      
      // Store user data
      await _storage.write(key: AppConstants.isLoggedInKey, value: 'true');
      await _storage.write(key: AppConstants.userProfileKey, value: user.toJson().toString());
      
      yield AuthAuthenticated(user);
    } catch (e) {
      yield AuthError('Mock login failed: $e');
    }
  }

  Stream<AuthState> _mapLogoutToState() async* {
    yield AuthLoading();
    
    try {
      await _storage.delete(key: AppConstants.isLoggedInKey);
      await _storage.delete(key: AppConstants.userProfileKey);
      yield AuthUnauthenticated();
    } catch (e) {
      yield AuthError('Logout failed: $e');
    }
  }
}
