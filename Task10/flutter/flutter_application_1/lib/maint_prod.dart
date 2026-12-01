import 'package:flutter/material.dart';
import 'core/di/injection_container.dart' as di;
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

const String apiBaseUrl = String.fromEnvironment(
  'BASE_URL',
  defaultValue: 'https://api.store.ru',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(apiBaseUrl: apiBaseUrl);
  runApp(const ProdApplication());
}

class ProdApplication extends StatelessWidget {
  const ProdApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Store App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: AppRouter.router,
    );
  }
}