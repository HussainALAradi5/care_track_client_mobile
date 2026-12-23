/// Server IngredientGroupDto: ingredients that belong together, such as Penicillins.
class IngredientGroup {
  const IngredientGroup({required this.id, required this.name});

  final String id;
  final String name;

  factory IngredientGroup.fromJson(Map<String, dynamic> json) =>
      IngredientGroup(id: json['id'] as String, name: json['name'] as String);
}
