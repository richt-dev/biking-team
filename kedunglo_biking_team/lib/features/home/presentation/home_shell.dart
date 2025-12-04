import 'package:flutter/material.dart';
import '../../activities/presentation/feed_screen.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  @override
  Widget build(BuildContext context) {
    // MVP: satu tab dulu, nanti bisa tambah bottom nav
    return const FeedScreen();
  }
}
