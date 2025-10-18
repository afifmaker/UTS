class Employee {
  final int? id;
  final String name;
  final String position;
  final double salary;
  final double allowance;
  final double deduction;
  final double totalSalary;

  Employee({
    this.id,
    required this.name,
    required this.position,
    required this.salary,
    required this.allowance,
    required this.deduction,
  }) : totalSalary = salary + allowance - deduction;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'position': position,
      'salary': salary,
      'allowance': allowance,
      'deduction': deduction,
      'totalSalary': totalSalary,
    };
  }

  factory Employee.fromMap(Map<String, dynamic> map) {
    return Employee(
      id: map['id'],
      name: map['name'],
      position: map['position'],
      salary: map['salary'],
      allowance: map['allowance'],
      deduction: map['deduction'],
    );
  }
}
