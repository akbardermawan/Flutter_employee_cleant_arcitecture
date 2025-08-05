import 'package:hive/hive.dart';
import '../../domain/entities/employee.dart';

@HiveType(typeId: 1)
class EmployeeModel extends Employee {
  EmployeeModel({
    @HiveField(4) required super.id,
    @HiveField(5) required super.name,
    @HiveField(6) required super.email,
    @HiveField(7) required super.address,
  });

  //merubah data Json menjadi data model
  factory EmployeeModel.fromJson(Map<String, dynamic> data) {
    return EmployeeModel(
      id: data["id"],
      name: data["name"],
      email: data["email"],
      address: data["address"],
    );
  }
  //merubah data model menjadi Json
  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "email": email, "address": address};
  }

  //merubah data List Json menjadi list model
  static List<EmployeeModel> fromJsonList(List<dynamic> dataList) {
    if (dataList.isEmpty) return [];
    return dataList
        .map((item) => EmployeeModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  // ✅ Tambahkan ini
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is EmployeeModel &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            name == other.name &&
            email == other.email &&
            address == other.address;
  }

  @override
  int get hashCode =>
      id.hashCode ^ name.hashCode ^ email.hashCode ^ address.hashCode;
}
