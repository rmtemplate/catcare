import 'package:catcare/data/models/doctor.dart';
import 'package:catcare/features/booking/doctor_booking_page.dart';
import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/splash/splash_page.dart';
import 'features/onboarding/onboarding_page.dart';
import 'features/home/home_page.dart';
import 'features/diagnosis/diagnosis_survey_page.dart';
import 'features/diseases/diseases_page.dart';
import 'features/help/help_page.dart';

class CatCareApp extends StatelessWidget {
  const CatCareApp({super.key});

  static const routeSplash = '/';
  static const routeOnboarding = '/onboarding';
  static const routeHome = '/home';
  static const routeDiagnosis = '/diagnosis';
  static const routeDiseases = '/diseases';
  static const routeHelp = '/help';
  static const routeDoctorDetail = '/doctor_detail';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CatCare',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      initialRoute: routeSplash,
      routes: {
        routeSplash: (_) => const SplashPage(),
        routeOnboarding: (_) => const OnboardingPage(),
        routeHome: (_) => const HomePage(),
        routeDiagnosis: (_) => const DiagnosisSurveyPage(),
        routeDiseases: (_) => const DiseasesPage(),
        routeHelp: (_) => const HelpPage(),
      },
      onGenerateRoute: (settings) {
          if (settings.name == routeDoctorDetail) {
            final doctor = settings.arguments as Doctor; // wajib Doctor
            return MaterialPageRoute(
              builder: (_) => DoctorBookingPage(doctor: doctor),
            );
          }
          return null; // fallback ke routes biasa
        },
      );
  }
}
