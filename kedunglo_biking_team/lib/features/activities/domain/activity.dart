class Activity {
  final String id;
  final String userName;
  final double distanceKm;
  final Duration duration;
  final double avgSpeed;
  final DateTime startedAt;

  const Activity({
    required this.id,
    required this.userName,
    required this.distanceKm,
    required this.duration,
    required this.avgSpeed,
    required this.startedAt,
  });
}
