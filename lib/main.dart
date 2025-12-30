import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/providers/providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const ProviderScope(
      child: TesbihatApp(),
    ),
  );
}

class TesbihatApp extends ConsumerWidget {
  const TesbihatApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isarInit = ref.watch(isarInitProvider);

    return MaterialApp(
      title: 'Tesbihat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: isarInit.when(
        data: (_) => const HomeScreen(),
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (err, stack) => Scaffold(
          body: Center(child: Text('Hata: $err')),
        ),
      ),
    );
  }
}
