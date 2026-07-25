import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:enterprise_flutter_app/services/auth_service.dart';
import 'package:enterprise_flutter_app/services/storage_service.dart';

// -----------------------------------------------------------------
// Events
// -----------------------------------------------------------------
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AppStartedEvent extends AuthEvent {}

class SendOtpRequestedEvent extends AuthEvent {
  final String phoneNumber;
  SendOtpRequestedEvent(this.phoneNumber);
  @override
  List<Object?> get props => [phoneNumber];
}

class VerifyOtpRequestedEvent extends AuthEvent {
  final String phoneNumber;
  final String otpCode;
  VerifyOtpRequestedEvent({required this.phoneNumber, required this.otpCode});
  @override
  List<Object?> get props => [phoneNumber, otpCode];
}

class GoogleLoginRequestedEvent extends AuthEvent {}

class LogoutRequestedEvent extends AuthEvent {}

// -----------------------------------------------------------------
// States
// -----------------------------------------------------------------
abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class OtpVerificationSent extends AuthState {
  final String phoneNumber;
  OtpVerificationSent(this.phoneNumber);
  @override
  List<Object?> get props => [phoneNumber];
}

class Authenticated extends AuthState {
  final String token;
  Authenticated(this.token);
  @override
  List<Object?> get props => [token];
}

class Unauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
  @override
  List<Object?> get props => [message];
}

// -----------------------------------------------------------------
// Bloc Store
// -----------------------------------------------------------------
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService;
  final StorageService _storageService;

  AuthBloc({
    required AuthService authService,
    required StorageService storageService,
  })  : _authService = authService,
        _storageService = storageService,
        super(AuthInitial()) {
    
    on<AppStartedEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final token = await _storageService.getToken();
        if (token != null && token.isNotEmpty) {
          emit(Authenticated(token));
        } else {
          emit(Unauthenticated());
        }
      } catch (e) {
        emit(Unauthenticated());
      }
    });

    on<SendOtpRequestedEvent>((event, emit) async {
      emit(AuthLoading());
      final success = await _authService.sendOtp(event.phoneNumber);
      if (success) {
        emit(OtpVerificationSent(event.phoneNumber));
      } else {
        emit(AuthError('Failed to send OTP. Please check the phone number.'));
      }
    });

    on<VerifyOtpRequestedEvent>((event, emit) async {
      emit(AuthLoading());
      final token = await _authService.verifyOtp(event.phoneNumber, event.otpCode);
      if (token != null) {
        await _storageService.saveToken(token);
        emit(Authenticated(token));
      } else {
        emit(AuthError('Invalid OTP. Please try again.'));
      }
    });

    on<GoogleLoginRequestedEvent>((event, emit) async {
      emit(AuthLoading());
      final token = await _authService.signInWithGoogle();
      if (token != null) {
        await _storageService.saveToken(token);
        emit(Authenticated(token));
      } else {
        emit(AuthError('Google sign in failed.'));
      }
    });

    on<LogoutRequestedEvent>((event, emit) async {
      emit(AuthLoading());
      await _storageService.clearToken();
      emit(Unauthenticated());
    });
  }
}
