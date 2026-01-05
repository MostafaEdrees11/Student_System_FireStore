import 'package:connect_firebase_with_flutter_app/features/auth/controller/auth_cubit.dart';
import 'package:connect_firebase_with_flutter_app/features/home/controller/home_cubit.dart';
import 'package:connect_firebase_with_flutter_app/features/home/view/add_student_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..getStudentFromServer(),
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddStudentScreen()));
          },
          backgroundColor: Colors.green,
          child: Icon(Icons.add, color: Colors.white),
        ),
        backgroundColor: Colors.white,
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            print("-------------state-------------");
            print(state);
            if (state is HomeFailure) {
              print("------------------failure-----------");
              return Center(child: Text("fail"));
            }
            if (state is HomeLoading) {
              print("------------------failure-----------");
              return Center(child: Text("Loading"));
            }
            print(state);
            if (state is GetStudentsSuccess) {
              if(state.students.isEmpty) return Text("No data");

              print("successssssssssss");
              return SafeArea(
                child: Column(
                  children: [
                    Text("Students", style: TextStyle(
                        color: Colors.green,
                        fontSize: 24,
                        fontWeight: FontWeight.w700
                    ),),
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.students.length,
                        itemBuilder: (context, index) {
                          final student = state.students[index];
                         return Container(
                           margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(width: 2, color: Colors.grey),
                            ),
                            child: ListTile(
                              title: Text(
                                "Name: ${student['name']}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                "Grade: ${student['grade']}",
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              trailing: Text(
                                "Age: ${student['age']}",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
