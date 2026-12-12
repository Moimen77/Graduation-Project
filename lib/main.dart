import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'package:grauation_project/core/utils/AppScale.dart';
import 'package:grauation_project/core/theme/theme.dart';
import 'package:grauation_project/core/utils/myServices.dart';
import 'package:grauation_project/features/OnboardingScreen/binding/onboarding_binding.dart';
import 'package:grauation_project/features/OnboardingScreen/view/onboarding_view.dart';
import 'package:grauation_project/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeservices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Graduation Project',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.from(colorScheme: AppTheme.light.colorScheme),
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        final scale = AppScale.of(context);
        final theme = AppTheme.light;
        return Theme(
          data: theme.copyWith(
            textTheme: theme.textTheme.apply(fontSizeFactor: scale),
          ),
          child: child!,
        );
      },
      initialBinding: OnboardingBinding(),
      home: OnboardingView(),
      getPages: AppPages.routes,
    );
  }
}
