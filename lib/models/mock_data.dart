import 'student.dart';

/// Mock Data Repository
class MockDataRepository {
  static final List<Student> _students = [
    Student(
      id: 'STU001',
      name: 'Amina Mwangi',
      course: 'Computer Science',
      enrollmentDate: DateTime(2024, 1, 15),
    ),
    Student(
      id: 'STU002',
      name: 'Joseph Otieno',
      course: 'Business Administration',
      enrollmentDate: DateTime(2024, 2, 10),
    ),
    Student(
      id: 'STU003',
      name: 'Wanjiru Njeri',
      course: 'Engineering',
      enrollmentDate: DateTime(2024, 1, 20),
    ),
    Student(
      id: 'STU004',
      name: 'Kevin Kamau',
      course: 'Data Science',
      enrollmentDate: DateTime(2023, 12, 5),
    ),
    Student(
      id: 'STU005',
      name: 'Susan Chebet',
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
