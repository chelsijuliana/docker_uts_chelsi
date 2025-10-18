import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ListEmployeesScreen extends StatefulWidget {
  const ListEmployeesScreen({super.key});

  @override
  State<ListEmployeesScreen> createState() => _ListEmployeesScreenState();
}

class _ListEmployeesScreenState extends State<ListEmployeesScreen> {
  List<dynamic> employeeList = [];
  bool isLoading = true;

  Future<void> fetchEmployees() async {
    setState(() => isLoading = true);

    const url = "http://10.90.213.189:8085/getKlinik.php";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          setState(() {
            employeeList = data["data"];
            isLoading = false;
          });
        } else {
          setState(() {
            employeeList = [];
            isLoading = false;
          });
        }
      } else {
        throw Exception("Gagal memuat data employees");
      }
    } catch (e) {
      print("❌ Error fetchEmployees: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    fetchEmployees();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        title: const Text(
          "Data Pegawai Klinik",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: fetchEmployees,
          )
        ],
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(color: Colors.blueAccent),
      )
          : employeeList.isEmpty
          ? const Center(
        child: Text(
          "Belum ada data pegawai",
          style: TextStyle(fontSize: 16, color: Colors.black54),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: employeeList.length,
        itemBuilder: (context, index) {
          final e = employeeList[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 10),
              leading: CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Text(
                  e["name"] != null && e["name"].isNotEmpty
                      ? e["name"][0].toUpperCase()
                      : "?",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(
                e["name"] ?? "-",
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 16),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(e["email"] ?? "-"),
                  const SizedBox(height: 4),
                  Text(
                    "${e["role"] ?? '-'} • ${e["department"] ?? '-'}",
                    style: const TextStyle(
                        fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "📞 ${e["phone"] ?? '-'}",
                    style: const TextStyle(
                        fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
              trailing: const Icon(Icons.chevron_right_rounded,
                  color: Colors.blueAccent),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/detailEmployee',
                  arguments: e,
                );
              },
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.pushNamed(context, '/addEmployee');
          if (result == true) fetchEmployees();
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Tambah Data"),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }
}
