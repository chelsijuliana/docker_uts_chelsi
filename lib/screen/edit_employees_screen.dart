import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../model/model_klinik.dart';

class EditEmployeesScreen extends StatefulWidget {
  final Datum employee;
  const EditEmployeesScreen({super.key, required this.employee});

  @override
  State<EditEmployeesScreen> createState() => _EditEmployeesScreenState();
}

class _EditEmployeesScreenState extends State<EditEmployeesScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;

  String? selectedRole;
  String? selectedDepartment;
  bool _isLoading = false;

  final List<String> roles = ["Dokter Umum", "Perawat", "Kasir"];
  final List<String> departments = ["Poli Umum", "Administrasi"];

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.employee.name);
    phoneController = TextEditingController(text: widget.employee.phone);
    emailController = TextEditingController(text: widget.employee.email);

    selectedRole = widget.employee.role;
    selectedDepartment = widget.employee.department;
  }

  Future<void> _update() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final url = Uri.parse("http://10.90.213.189:8085/editKlinik.php");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": widget.employee.id,
          "name": nameController.text,
          "role": selectedRole,
          "phone": phoneController.text,
          "email": emailController.text,
          "department": selectedDepartment,
        }),
      );

      final data = jsonDecode(response.body);
      setState(() => _isLoading = false);

      if (data["success"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(" ${data['message']}")),
        );
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(" ${data['message']}")),
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Terjadi kesalahan: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Edit Employee",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildTextField(nameController, "Name", Icons.person, true),

                  // Dropdown Role
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: DropdownButtonFormField<String>(
                      value: selectedRole,
                      decoration: InputDecoration(
                        labelText: "Role",
                        prefixIcon: const Icon(Icons.work, color: Colors.blueAccent),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: roles.map((role) {
                        return DropdownMenuItem(
                          value: role,
                          child: Text(role),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => selectedRole = value);
                      },
                      validator: (value) =>
                      value == null ? "Role wajib dipilih" : null,
                    ),
                  ),

                  _buildTextField(phoneController, "Phone", Icons.phone),
                  _buildTextField(emailController, "Email", Icons.email),

                  // Dropdown Department
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: DropdownButtonFormField<String>(
                      value: selectedDepartment,
                      decoration: InputDecoration(
                        labelText: "Department",
                        prefixIcon: const Icon(Icons.apartment, color: Colors.blueAccent),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: departments.map((dept) {
                        return DropdownMenuItem(
                          value: dept,
                          child: Text(dept),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => selectedDepartment = value);
                      },
                      validator: (value) =>
                      value == null ? "Department wajib dipilih" : null,
                    ),
                  ),

                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _isLoading ? null : _update,
                      icon: const Icon(Icons.save, color: Colors.white),
                      label: Text(
                        _isLoading ? "Menyimpan..." : "Update",
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData icon,
      [bool required = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) {
          if (required && (value == null || value.isEmpty)) {
            return "$label wajib diisi";
          }
          return null;
        },
      ),
    );
  }
}
