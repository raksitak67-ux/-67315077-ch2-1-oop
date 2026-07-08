class Employee {
  String name;
  Employee(this.name);
  double calculateSalary() {
    return 0;
  }
}
class FullTimeEmployee extends Employee {
  double monthlySalary;
  FullTimeEmployee(String name, this.monthlySalary) : super(name);
  @override
  double calculateSalary() {
    return monthlySalary;
  }
}
class PartTimeEmployee extends Employee {
  double hourlyRate;
  int hoursWorked;

  PartTimeEmployee(String name, this.hourlyRate, this.hoursWorked)
      : super(name);
  @override
  double calculateSalary() {
    return hourlyRate * hoursWorked;
  }
}

void main() {
  List<Employee> employees = [
    FullTimeEmployee('รักษิตา', 30000),
    PartTimeEmployee('พิมม์ณัฐา', 150, 80),
    FullTimeEmployee('สิทธิพล', 35000),
    PartTimeEmployee('ลำดวน', 200, 60),
  ];
  for (var employee in employees) {
    print('${employee.name} ได้รับเงินเดือน ${employee.calculateSalary()} บาท');
  }
}