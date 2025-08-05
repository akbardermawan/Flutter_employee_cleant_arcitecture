import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class Employee extends Equatable {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String email;
  @HiveField(3)
  final String address;

  Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.address,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id, name, email, address];
}
