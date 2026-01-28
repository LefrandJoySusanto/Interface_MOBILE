class Employee {
  final String idEmployee;
  final String name;

  Employee({
    required this.idEmployee,
    required this.name,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      idEmployee: json['id_employee'],
      name: json['nama_employee'],
    );
  }
}
