import 'package:flutter/material.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/detail_employee/detail_employee_bloc.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/detail_employee/detail_employee_event.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/detail_employee/detail_employee_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailEmployeePage extends StatefulWidget {
  final String? id;
  const DetailEmployeePage({super.key, required this.id});

  @override
  State<DetailEmployeePage> createState() => _DetailEmployeePageState();
}

class _DetailEmployeePageState extends State<DetailEmployeePage> {
  @override
  void initState() {
    super.initState();
    if (widget.id != null) {
      context.read<DetailEmployeeBloc>().add(
        DetailEmployeeRequested(widget.id!),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Employee")),
      body: BlocBuilder<DetailEmployeeBloc, DetailEmployeeState>(
        builder: (context, state) {
          if (state is DetailEmployeeStateLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DetailEmployeeStateError) {
            return Center(child: Text(state.message));
          }

          if (state is DetailEmployeeStateLoaded) {
            final employee = state.employee;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Name: ${employee.name}"),
                  Text("Email: ${employee.email}"),
                  Text("Address: ${employee.address}"),
                ],
              ),
            );
          }

          return const Center(child: Text("No data."));
        },
      ),
    );
  }
}
