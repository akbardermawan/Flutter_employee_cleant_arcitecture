// lib/core/routes/router.dart

import 'package:flutter/material.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/pages/all_employee_page.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/pages/detail_employee_page.dart';
import 'package:flutter_application_clean_arcitecture/features/note/presentation/pages/note_page.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  GoRouter get router => GoRouter(
    initialLocation: "/",
    routes: [
      GoRoute(
        path: "/",
        name: "all_employee",
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: AllEmployeePage()),
        routes: [
          GoRoute(
            path: "detail-employee/:id",
            name: "detail_employee",
            pageBuilder: (context, state) {
              final id = state.pathParameters['id'];
              return NoTransitionPage(child: DetailEmployeePage(id: id));
            },
          ),
        ],
      ),
      GoRoute(
        path: "/note",
        name: "note",
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: NotePage()),
      ),
    ],
    errorPageBuilder: (context, state) => MaterialPage(
      child: Scaffold(
        body: Center(child: Text('Page not found: ${state.uri}')),
      ),
    ),
  );
}
