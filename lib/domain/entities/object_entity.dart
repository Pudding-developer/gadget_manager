import 'package:equatable/equatable.dart';

class ObjectEntity extends Equatable {
  final String id;
  final String name;
  final Map<String, dynamic>? data;

  const ObjectEntity({
    required this.id,
    required this.name,
    this.data,
  });

  @override
  List<Object?> get props => [id, name, data];
}
