import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/firebase_auth_service.dart';

// Firebase Auth Service provider
final firebaseAuthServiceProvider = Provider<FirebaseAuthService>((ref) {
  return FirebaseAuthService();
});

// Current user provider
final currentUserProvider = StreamProvider<User?>((ref) {
  final authService = ref.watch(firebaseAuthServiceProvider);
  return authService.authStateChanges;
});

// User authentication state
final isAuthenticatedProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user.when(
    data: (user) => user != null,
    loading: () => false,
    error: (_, __) => false,
  );
});

// Get current user ID
final currentUserIdProvider = Provider<String?>((ref) {
  final user = ref.watch(currentUserProvider);
  return user.when(
    data: (user) => user?.uid,
    loading: () => null,
    error: (_, __) => null,
  );
});

// Get current user email
final currentUserEmailProvider = Provider<String?>((ref) {
  final user = ref.watch(currentUserProvider);
  return user.when(
    data: (user) => user?.email,
    loading: () => null,
    error: (_, __) => null,
  );
});

// Auth state controller
final authStateNotifierProvider =
    StateNotifierProvider<AuthStateNotifier, AuthState>((ref) {
      final authService = ref.watch(firebaseAuthServiceProvider);
      return AuthStateNotifier(authService);
    });

/// Auth state
class AuthState {
  static const _unset = Object();

  final bool isLoading;
  final bool isAuthenticated;
  final User? user;
  final String? error;
  final AuthStep currentStep;

  const AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.user,
    this.error,
    this.currentStep = AuthStep.initial,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    User? user,
    Object? error = _unset,
    AuthStep? currentStep,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      error: identical(error, _unset) ? this.error : error as String?,
      currentStep: currentStep ?? this.currentStep,
    );
  }
}

enum AuthStep {
  initial,
  signIn,
  signUp,
  phoneVerification,
  onboarding,
  authenticated,
}

/// Auth state notifier
class AuthStateNotifier extends StateNotifier<AuthState> {
  final FirebaseAuthService _authService;

  AuthStateNotifier(this._authService) : super(const AuthState());

  /// Sign up with email
  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final userCredential = await _authService.signUpWithEmail(
        email: email,
        password: password,
      );
      state = state.copyWith(
        isLoading: false,
        user: userCredential.user,
        currentStep: AuthStep.onboarding,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Sign in with email
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final userCredential = await _authService.signInWithEmail(
        email: email,
        password: password,
      );
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: userCredential.user,
        currentStep: AuthStep.authenticated,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Sign in with Google
  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final userCredential = await _authService.signInWithGoogle();
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: userCredential.user,
        currentStep: AuthStep.onboarding,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Request phone verification
  Future<void> requestPhoneVerification({
    required String phoneNumber,
    required Function(String verificationId) onCodeSent,
  }) async {
    state = state.copyWith(
      isLoading: true,
      error: null,
      currentStep: AuthStep.phoneVerification,
    );
    try {
      await _authService.signInWithPhoneNumber(
        phoneNumber: phoneNumber,
        onCodeSent: (verificationId) {
          onCodeSent(verificationId);
        },
        onError: (e) {
          state = state.copyWith(
            isLoading: false,
            error: e.message ?? 'Phone verification failed',
          );
        },
      );
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Verify phone code
  Future<void> verifyPhoneCode({
    required String verificationId,
    required String smsCode,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final userCredential = await _authService.verifyPhoneCode(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: userCredential.user,
        currentStep: AuthStep.onboarding,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Complete onboarding
  Future<void> completeOnboarding() async {
    state = state.copyWith(
      isAuthenticated: true,
      currentStep: AuthStep.authenticated,
    );
  }

  /// Reset password
  Future<void> resetPassword({required String email}) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await _authService.resetPassword(email: email);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Sign out
  Future<void> signOut() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await _authService.signOut();
      state = const AuthState(currentStep: AuthStep.initial);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }
}
