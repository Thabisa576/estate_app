import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/id_verification.dart';
import 'screens/email_verification.dart';
import 'screens/password_setup.dart';
import 'screens/terms_acceptance.dart';
import 'screens/account_created.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';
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
      initialRoute: '/splash',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/splash':
            return FadePageTransition(page: SplashScreen());
          case '/id-verification':
            return SharedAxisPageTransition(page: IDVerificationPage());
          case '/email-verification':
            return SharedAxisPageTransition(page: EmailVerificationPage());
          case '/password-setup':
            return SharedAxisPageTransition(page: PasswordSetupPage());
          case '/terms':
            return SharedAxisPageTransition(page: TermsAcceptancePage());
          case '/account-created':
            return SharedAxisPageTransition(page: AccountCreatedPage());
          case '/login':
            return SharedAxisPageTransition(page: LoginPage());
          case '/home':
            return SharedAxisPageTransition(page: HomePage());
          default:
            return null;
        }
      },
    );
  }
}