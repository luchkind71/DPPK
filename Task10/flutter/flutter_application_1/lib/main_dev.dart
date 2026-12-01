import 'package:flutter/material.dart';
import 'core/di/injection_container.dart' as di;
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

const String apiBaseUrl = String.fromEnvironment(
  'BASE_URL',
  defaultValue: 'https://dev.api.store.ru',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(apiBaseUrl: apiBaseUrl);
  runApp(const DevApplication());
}

class DevApplication extends StatelessWidget {
  const DevApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Store App DEV',
      debugShowCheckedModeBanner: true,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: AppRouter.router,
    );
  }
}