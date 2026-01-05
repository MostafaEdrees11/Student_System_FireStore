
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final fireAuth = FirebaseAuth.instance;

  TextEditingController emailControl = TextEditingController();
  TextEditingController passwordControl = TextEditingController();

  Future<void> signUp() async {

    try {
      emit(SignUpLoading());

      await fireAuth.createUserWithEmailAndPassword(
          email: emailControl.text,
          password: passwordControl.text);

      emit(SignUpSuccess());
    } on FirebaseException catch(e) {
      emit(SignUpFailure());
    } catch(e) {
      emit(SignUpFailure());
    }
  }

  Future<void> login() async {
    try {
      emit(LoginLoading());

      await fireAuth.signInWithEmailAndPassword(email: emailControl.text, password: passwordControl.text);

      emit(LoginSuccess());
    } on FirebaseException catch(e) {
      emit(LoginFailure());
    } catch(e) {
      emit(LoginFailure());
    }
  }
}
