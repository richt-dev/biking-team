import 'dart:async';
import '../domain/activity.dart';

class MockActivityRepository {
  Future<List<Activity>> getFeed() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      Activity(
        id: 'act_1',
        userName: 'Noah',
        distanceKm: 32.4,
        duration: const Duration(hours: 1, minutes: 25),
        avgSpeed: 22.8,
        startedAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Activity(
        id: 'act_2',
        userName: 'Budi',
        distanceKm: 18.7,
        duration: const Duration(hours: 0, minutes: 54),
        avgSpeed: 20.5,
        startedAt: DateTime.now().subtract(const Duration(hours: 6)),
      ),
    ];
  }
}
