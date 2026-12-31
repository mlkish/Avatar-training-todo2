
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/di/di.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/core/services/hive_service.dart';
import 'package:todo/features/login/domain/di/di.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initModule();
  initLoginRequest();

  await Get.putAsync<HiveService>(
        () => HiveService().init(),
    permanent: true,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ToDo App',
      onGenerateRoute: RouteGenerator.getRoute,
      initialRoute: Routes.login,
    );
  }
}
