class Project {
  final String id;
  final String name;
  final String description;
  final String status;

  Project({
    required this.id,
    required this.name,
    required this.description,
    required this.status,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
    );
  }
}
