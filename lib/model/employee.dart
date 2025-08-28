class Employee{
  final String name;
  final String position;
  final double salary;
  final String department;
  final String? email;
  final String? phoneNumber;
  final String? image;
  final String address;

  Employee({
    required this.name,
    required this.position,
    required this.salary,
    required this.department,
    this.email,
    this.phoneNumber,
    this.image,
    required this.address,
  });
}