import 'student.dart';

/// Mock Data Repository
class MockDataRepository {
  static final List<Student> _students = [
    Student(
      id: 'STU001',
      name: 'Alexander James Mitchell',
      course: 'Computer Science',
      enrollmentDate: DateTime(2024, 1, 15),
    ),
    Student(
      id: 'STU002',
      name: 'Jessica Marie Rodriguez',
      course: 'Business Administration',
      enrollmentDate: DateTime(2024, 2, 10),
    ),
    Student(
      id: 'STU003',
      name: 'Christopher David Chen',
      course: 'Engineering',
      enrollmentDate: DateTime(2024, 1, 20),
    ),
    Student(
      id: 'STU004',
      name: 'Emily Grace Williams',
      course: 'Data Science',
      enrollmentDate: DateTime(2023, 12, 5),
    ),
    Student(
      id: 'STU005',
      name: 'Michael Anthony Thompson',
      course: 'Software Development',
      enrollmentDate: DateTime(2024, 3, 1),
    ),
  ];

  static List<Student> getStudents() => List.from(_students);

  static Student? getStudentById(String id) {
    try {
      return _students.firstWhere((student) => student.id == id);
    } catch (e) {
      return null;
    }
  }

  static void addStudent(Student student) {
    _students.add(student);
  }

  static int getTotalStudents() => _students.length;

  static List<String> getActiveCourses() {
    final courses = <String>{};
    for (var student in _students) {
      courses.add(student.course);
    }
    return courses.toList();
  }
}
