import 'package:connect_firebase_with_flutter_app/features/auth/controller/auth_cubit.dart';
import 'package:connect_firebase_with_flutter_app/features/home/controller/home_cubit.dart';
import 'package:connect_firebase_with_flutter_app/features/home/view/view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddStudentScreen extends StatelessWidget {
  const AddStudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state is StudentsAddSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Student Added Successfully"),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<HomeCubit>();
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
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text("Enter Student data: ",style: TextStyle(color: Colors.green, fontSize: 22, fontWeight: FontWeight.w600),),
                    SizedBox(height: 24,),
                    Text(
                      "Name",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 8),
                    TextFormField(
                      controller: cubit.nameControl,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        hintText: "Enter student name",
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                            borderRadius: BorderRadius.circular(30)
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blue),
                            borderRadius: BorderRadius.circular(30)
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red),
                            borderRadius: BorderRadius.circular(30)
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Age",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 8),
              
                    TextFormField(
                      controller: cubit.ageControl,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        hintText: "Enter student age",
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                            borderRadius: BorderRadius.circular(30)
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blue),
                            borderRadius: BorderRadius.circular(30)
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red),
                            borderRadius: BorderRadius.circular(30)
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Grade",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 8),
              
                    TextFormField(
                      controller: cubit.gradeControl,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        hintText: "Enter student grade",
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                            borderRadius: BorderRadius.circular(30)
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blue),
                            borderRadius: BorderRadius.circular(30)
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red),
                            borderRadius: BorderRadius.circular(30)
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () async {
                        cubit.addStudentToServer();
                        await Future.delayed(Duration(seconds: 2));
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => MainHomeScreen()));
                      },
                        style: ElevatedButton.styleFrom(

                          backgroundColor: Colors.green
                        ),
                      child: Text("Add Student",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
