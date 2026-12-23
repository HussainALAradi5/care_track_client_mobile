/// Server IngredientDto: what a medicine contains, and the group it belongs to when it has one.
class Ingredient {
  const Ingredient({required this.id, required this.name, this.groupName});

  final String id;
  final String name;
  final String? groupName;

  factory Ingredient.fromJson(Map<String, dynamic> json) =>
      Ingredient(id: json['id'] as String, name: json['name'] as String, groupName: json['groupName'] as String?);
}
