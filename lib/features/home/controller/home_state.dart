part of 'home_cubit.dart';

abstract class HomeState {}

final class HomeInitial extends HomeState {}

final class HomeLoading extends HomeState {}

final class StudentsAddSuccess extends HomeState {}

final class GetStudentsSuccess extends HomeState {
  List<QueryDocumentSnapshot> students;

  GetStudentsSuccess(this.students);
}

final class HomeFailure extends HomeState {}
