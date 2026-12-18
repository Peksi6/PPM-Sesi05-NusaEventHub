class EventItem {
  final String id;
  final String title;
  final String category;
  final String speaker;
  final String description;
  final String venue;
  final DateTime date;
  final int quota;

  const EventItem({
    required this.id,
    required this.title,
    required this.category,
    required this.speaker,
    required this.description,
    required this.venue,
    required this.date,
    required this.quota,
  });
}
