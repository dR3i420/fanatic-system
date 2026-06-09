/// Student Data Model
class Student {
  final String id;
  final String name;
  final String course;
  final DateTime enrollmentDate;

  Student({
    required this.id,
    required this.name,
    required this.course,
    required this.enrollmentDate,
  });

  @override
  String toString() => 'Student(id: $id, name: $name, course: $course)';
}
