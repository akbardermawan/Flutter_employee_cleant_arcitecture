import 'package:flutter/material.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/entities/employee.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/all_employee/all_employee_bloc.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/all_employee/all_employee_event.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/all_employee/all_employee_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_application_clean_arcitecture/injection.dart'; // pastikan ini sesuai path

class AllEmployeePage extends StatelessWidget {
  const AllEmployeePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          appInjection<AllEmployeeBloc>()..add(const AllEmployeeRequested()),
      child: Scaffold(
        appBar: AppBar(title: const Text("All Employees")),
        body: BlocBuilder<AllEmployeeBloc, AllEmployeeState>(
          builder: (context, state) {
            if (state is AllEmployeeLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is AllEmployeeError) {
              return Center(child: Text(state.message));
            }

            if (state is AllEmployeeLoaded) {
              final List<Employee> allEmployee = state.allEmployee;

              if (allEmployee.isEmpty) {
                return const Center(child: Text("No employees found."));
              }

              return ListView.builder(
                itemCount: allEmployee.length,
                itemBuilder: (context, index) {
                  final employee = allEmployee[index];
                  return ListTile(
                    title: Text(employee.name),
                    subtitle: Text("ID: ${employee.id}"),
                    onTap: () {
                      context.push("/detail-employee/${employee.id}");
                    },
                  );
                },
              );
            }

            return const SizedBox.shrink(); // fallback
          },
        ),
      ),
    );
  }
}
