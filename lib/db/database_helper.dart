import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/employee.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;
  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDB('payroll.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE employee(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        position TEXT,
        salary REAL,
        allowance REAL,
        deduction REAL,
        totalSalary REAL
      )
    ''');
  }

  Future<int> insertEmployee(Employee e) async {
    final db = await instance.database;
    return await db.insert('employee', e.toMap());
  }

  Future<List<Employee>> getEmployees() async {
    final db = await instance.database;
    final result = await db.query('employee', orderBy: 'id DESC');
    return result.map((m) => Employee.fromMap(m)).toList();
  }

  Future<int> updateEmployee(Employee e) async {
    final db = await instance.database;
    return await db.update(
      'employee',
      e.toMap(),
      where: 'id = ?',
      whereArgs: [e.id],
    );
  }

  Future<int> deleteEmployee(int id) async {
    final db = await instance.database;
    return await db.delete('employee', where: 'id = ?', whereArgs: [id]);
  }
}
