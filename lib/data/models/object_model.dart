import 'package:gadget_manager/domain/entities/object_entity.dart';

class ObjectModel extends ObjectEntity {
  const ObjectModel({
    required super.id,
    required super.name,
    super.data,
  });

  factory ObjectModel.fromJson(Map<String, dynamic> json) {
    return ObjectModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Unknown',
      data: json['data'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) 'id': id,
      'name': name,
      if (data != null) 'data': data,
    };
  }
}
