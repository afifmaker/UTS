import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/employee.dart';

class AddEmployeePage extends StatefulWidget {
  final Employee? employee;
  const AddEmployeePage({super.key, this.employee});

  @override
  State<AddEmployeePage> createState() => _AddEmployeePageState();
}

class _AddEmployeePageState extends State<AddEmployeePage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final positionController = TextEditingController();
  final salaryController = TextEditingController();
  final allowanceController = TextEditingController();
  final deductionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.employee != null) {
      nameController.text = widget.employee!.name;
      positionController.text = widget.employee!.position;
      salaryController.text = widget.employee!.salary.toString();
      allowanceController.text = widget.employee!.allowance.toString();
      deductionController.text = widget.employee!.deduction.toString();
    }
  }

  void _saveEmployee() async {
    if (_formKey.currentState!.validate()) {
      final emp = Employee(
        id: widget.employee?.id,
        name: nameController.text,
        position: positionController.text,
        salary: double.tryParse(salaryController.text) ?? 0,
        allowance: double.tryParse(allowanceController.text) ?? 0,
        deduction: double.tryParse(deductionController.text) ?? 0,
      );

      if (widget.employee == null) {
        await DatabaseHelper.instance.insertEmployee(emp);
      } else {
        await DatabaseHelper.instance.updateEmployee(emp);
      }

      if (!mounted) return;
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.employee == null ? "Tambah Karyawan" : "Edit Karyawan"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Nama Karyawan"),
                validator: (v) => v!.isEmpty ? "Nama wajib diisi" : null,
              ),
              TextFormField(
                controller: positionController,
                decoration: const InputDecoration(labelText: "Jabatan"),
                validator: (v) => v!.isEmpty ? "Jabatan wajib diisi" : null,
              ),
              TextFormField(
                controller: salaryController,
                decoration: const InputDecoration(labelText: "Gaji Pokok"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: allowanceController,
                decoration: const InputDecoration(labelText: "Tunjangan"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: deductionController,
                decoration: const InputDecoration(labelText: "Potongan"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _saveEmployee,
                icon: const Icon(Icons.save),
                label: const Text("Simpan"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
