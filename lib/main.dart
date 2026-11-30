import 'package:adaptive_dashboard/features/dashboard/cubits/all_expenses_cubit/expenses_cubit.dart';
import 'package:adaptive_dashboard/features/dashboard/cubits/drawer_cubit/drawer_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/dashboard/views/dashboard_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => DrawerCubit()),
          BlocProvider(create: (context) => ExpensesCubit()),
        ],
        child: const DashboardView(),
      ),
    );
  }
}
