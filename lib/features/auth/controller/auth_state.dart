part of 'auth_cubit.dart';

abstract class AuthState {}

final class AuthInitial extends AuthState {}

/* Login */
final class LoginLoading extends AuthState {}
final class LoginSuccess extends AuthState {}
final class LoginFailure extends AuthState {}


/* SignUp */
final class SignUpLoading extends AuthState {}
final class SignUpSuccess extends AuthState {}
final class SignUpFailure extends AuthState {}