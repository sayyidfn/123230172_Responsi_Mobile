import 'package:hive/hive.dart';
part 'spell_model.g.dart';

@HiveType(typeId: 0)
class SpellModel extends HiveObject {
  @HiveField(0)
  final String name; // Dipetakan dari 'spell'
  @HiveField(1)
  final String description; // Dipetakan dari 'use'

  SpellModel({required this.name, required this.description});

  factory SpellModel.fromJson(Map<String, dynamic> json) {
    return SpellModel(
      name: json['spell'] ?? 'Unknown',
      description: json['use'] ?? 'No description',
    );
  }
}
