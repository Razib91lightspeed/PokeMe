part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class OtpSent extends AuthState {
  final String verificationId;
  OtpSent({required this.verificationId});
  
  @override
  List<Object?> get props => [verificationId];
}

class Authenticated extends AuthState {
  final User user;
  Authenticated({required this.user});
  
  @override
  List<Object?> get props => [user];
}

class Unauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError({required this.message});
  
  @override
  List<Object?> get props => [message];
}
