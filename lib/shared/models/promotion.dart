class Promotion {
  const Promotion({
    required this.id,
    required this.title,
    required this.description,
    required this.badge,
    required this.expiresAt,
  });

  final String id;
  final String title;
  final String description;
  final String badge;
  final DateTime expiresAt;
}
