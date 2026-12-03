import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StudentManagementProvider with ChangeNotifier {
  final CollectionReference<Map<String, dynamic>> _studentsCollection =
      FirebaseFirestore.instance.collection('students');

  List<StudentModel> studentList = [];
  bool isLoading = false;
  String? errorMessage;

  /// Returns a real-time stream of student documents from Firestore.
  Stream<QuerySnapshot<Map<String, dynamic>>> getStudentsStream() {
    return _studentsCollection.snapshots();
  }

  /// Adds a student to both Firestore and the local list.
  Future<void> addStudent({required StudentModel student}) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final docRef = await _studentsCollection.add(student.toJson());
      studentList.add(student.copyWith(docId: docRef.id));

      debugPrint("----------------------------");
      debugPrint("Added to Firestore (${docRef.id}): $student");
      debugPrint("Local list length: ${studentList.length}");
      debugPrint("----------------------------");
    } catch (e) {
      errorMessage = e.toString();
      debugPrint("Error adding student to Firestore: $e");
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Updates an existing student document in Firestore.
  Future<void> updateStudent({
    required String docId,
    required StudentModel student,
  }) async {
    try {
      errorMessage = null;
      await _studentsCollection.doc(docId).update(student.toJson());

      final index = studentList.indexWhere((s) => s.docId == docId);
      if (index != -1) {
        studentList[index] = student.copyWith(docId: docId);
      }
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      debugPrint("Error updating student in Firestore: $e");
      notifyListeners();
      rethrow;
    }
  }

  /// Deletes a student document from Firestore.
  Future<void> deleteStudent({required String docId}) async {
    try {
      errorMessage = null;
      await _studentsCollection.doc(docId).delete();
      studentList.removeWhere((s) => s.docId == docId);
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      debugPrint("Error deleting student from Firestore: $e");
      notifyListeners();
      rethrow;
    }
  }

  void printStudentList() {
    debugPrint(studentList.toString());
  }
}