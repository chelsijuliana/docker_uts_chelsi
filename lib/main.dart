import 'package:flutter/material.dart';


import 'screen/login_screen.dart';
import 'screen/register_screen.dart';
import 'screen/list_employees_screen.dart';
import 'screen/add_employees_screen.dart';
import 'screen/detail_employees_screen.dart';
import 'screen/edit_employees_screen.dart';
import 'model/model_klinik.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manajemen Pegawai',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF0F4FF),
      ),
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(builder: (_) => const LoginScreen());

          case '/register':
            return MaterialPageRoute(builder: (_) => const RegisterScreen());

          case '/listEmployee':
            return MaterialPageRoute(builder: (_) => const ListEmployeesScreen());

          case '/addEmployee':
            return MaterialPageRoute(builder: (_) => const AddEmployeesScreen());

          case '/detailEmployee':
            final employee = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (_) => DetailEmployeesScreen(employee: employee),
            );

          case '/editEmployee':
          // 🟢 kalau data dikirim dari DetailPegawaiScreen (Map), ubah ke Datum dulu
            final employeeMap = settings.arguments as Map<String, dynamic>;
            final employee = Datum(
              id: employeeMap['id'],
              name: employeeMap['name'],
              role: employeeMap['role'],
              phone: employeeMap['phone'],
              email: employeeMap['email'],
              department: employeeMap['department'],
            );
            return MaterialPageRoute(
              builder: (_) => EditEmployeesScreen(employee: employee),
            );

          default:
            return MaterialPageRoute(
              builder: (_) => const Scaffold(
                body: Center(
                  child: Text("Halaman tidak ditemukan"),
                ),
              ),
            );
        }
      },
    );
  }
}
