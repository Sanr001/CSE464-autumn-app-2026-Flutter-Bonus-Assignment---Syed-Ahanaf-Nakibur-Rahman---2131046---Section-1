import 'dart:convert';

StudentModel studentModelFromJson(String str) =>
    StudentModel.fromJson(json.decode(str));

String studentModelToJson(StudentModel data) => json.encode(data.toJson());

class StudentModel {
  final String? docId;
  final int id;
  final String name;
  final String department;
  final double cgpa;

  StudentModel({
    this.docId,
    required this.id,
    required this.name,
    required this.department,
    required this.cgpa,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json, {String? docId}) =>
      StudentModel(
        docId: docId,
        id: (json["id"] as num?)?.toInt() ?? 0,
        name: json["name"]?.toString() ?? "",
        department: json["department"]?.toString() ?? "",
        cgpa: (json["cgpa"] as num?)?.toDouble() ?? 0.0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "department": department,
        "cgpa": cgpa,
      };

  StudentModel copyWith({
    String? docId,
    int? id,
    String? name,
    String? department,
    double? cgpa,
  }) =>
      StudentModel(
        docId: docId ?? this.docId,
        id: id ?? this.id,
        name: name ?? this.name,
        department: department ?? this.department,
        cgpa: cgpa ?? this.cgpa,
      );

  @override
  String toString() {
    return "ID: $id , name: $name, dis: $department , CGPA: $cgpa ";
  }
}
