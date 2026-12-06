import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'data/host_data.dart';
import 'data/host_review_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HostReviewStorage.loadReviews(HostData.hosts);

  runApp(const TuniHostApp());
}

class TuniHostApp extends StatelessWidget {
  const TuniHostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TuniHost',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
