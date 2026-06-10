import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static const _databaseName = 'eduman.db';
  static const _databaseVersion = 1;

  static const tableStudents = 'Students';
  static const columnId = 'id';
  static const columnName = 'name';
  static const columnCourse = 'course';

  static final DBHelper instance = DBHelper._privateConstructor();
  static Database? _database;

  DBHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(
      'CREATE TABLE Students(id INTEGER PRIMARY KEY, name TEXT, course TEXT)',
    );
  }

  /// Create: Insert a new student record.
  Future<int> insertStudent(Map<String, dynamic> student) async {
    final db = await database;
    return await db.insert(tableStudents, student);
  }

  /// Read: Retrieve all students.
  Future<List<Map<String, dynamic>>> getStudents() async {
    final db = await database;
    return await db.query(tableStudents);
  }

  /// Update: Modify an existing student's details.
  Future<int> updateStudent(int id, Map<String, dynamic> student) async {
    final db = await database;
    return await db.update(
      tableStudents,
      student,
      where: '$columnId = ?',
      whereArgs: [id],
    );
  }

  /// Delete: Remove a student by ID.
  Future<int> deleteStudent(int id) async {
    final db = await database;
    return await db.delete(
      tableStudents,
      where: '$columnId = ?',
      whereArgs: [id],
    );
  }
}
