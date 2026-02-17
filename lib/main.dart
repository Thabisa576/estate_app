import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/id_verification.dart';
import 'screens/email_verification.dart';
import 'screens/password_setup.dart';
import 'screens/terms_acceptance.dart';
import 'screens/account_created.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';
import 'screens/apartment_type_selection.dart';
import 'screens/available_units.dart';
import 'screens/extras_selection.dart';
import 'screens/application_summary.dart';
import 'widgets/page_transitions.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Estate App',
      theme: ThemeData(
        primaryColor: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute:
          '/apartment-selection', // Temporarily change from '/login' to '/apartment-selection'
      onGenerateRoute: (settings) {
        print('🔵 Navigating to: ${settings.name}'); // Debug print
        switch (settings.name) {
          case '/login':
            return SharedAxisPageTransition(page: const LoginPage());
          case '/splash':
            return FadePageTransition(page: const SplashScreen());
          case '/id-verification':
            return SharedAxisPageTransition(page: const IDVerificationPage());
          case '/email-verification':
            return SharedAxisPageTransition(
              page: const EmailVerificationPage(),
            );
          case '/password-setup':
            return SharedAxisPageTransition(page: const PasswordSetupPage());
          case '/terms':
            return SharedAxisPageTransition(page: const TermsAcceptancePage());
          case '/account-created':
            return SharedAxisPageTransition(page: const AccountCreatedPage());
          case '/apartment-selection':
            return SharedAxisPageTransition(
              page: const ApartmentTypeSelectionPage(),
            );
          case '/available-units':
            return SharedAxisPageTransition(page: const AvailableUnitsPage());
          case '/extras-selection':
            return SharedAxisPageTransition(page: const ExtrasSelectionPage());
          case '/application-summary':
            return SharedAxisPageTransition(
              page: const ApplicationSummaryPage(),
            );
          case '/home':
            return SharedAxisPageTransition(page: const HomePage());
          default:
            return null;
        }
      },
    );
  }
}
