
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connect_firebase_with_flutter_app/features/home/view/add_student_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  /* Add to Collection */
  final cloud = FirebaseFirestore.instance;

  TextEditingController nameControl = TextEditingController();
  TextEditingController ageControl = TextEditingController();
  TextEditingController gradeControl = TextEditingController();

  Future<void> addStudentToServer() async {
    emit(HomeLoading());

    try {
      await cloud.collection('students').add({
        'name': nameControl.text,
        'age': ageControl.text,
        'grade': gradeControl.text
      });
      emit(StudentsAddSuccess());
    } catch (e) {
      emit(HomeFailure());
    }
  }

  /* Get Collection */
  Future<void> getStudentFromServer() async {
    emit(HomeLoading());

    try {
      final response = await cloud.collection('students').get();
      emit(GetStudentsSuccess(response.docs));
    } catch (e) {
      emit(HomeFailure());
    }
  }
}
