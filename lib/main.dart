import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';
import 'screens/payment_page.dart';
import 'screens/apartment_type_selection.dart';
import 'screens/id_verification.dart';
import 'screens/email_verification.dart';
import 'screens/password_setup.dart';
import 'screens/terms_acceptance.dart';
import 'screens/account_created.dart';
import 'screens/available_units.dart';
import 'screens/extras_selection.dart';
import 'screens/application_summary.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Estate App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(), // removed const
        '/home': (context) => HomePage(), // removed const
        '/payment': (context) => PaymentPage(), // removed const
        '/apartment-selection': (context) => ApartmentTypeSelectionPage(), // removed const
        '/id-verification': (context) => IDVerificationPage(), // removed const
        '/email-verification': (context) => EmailVerificationPage(), // removed const
        '/password-setup': (context) => PasswordSetupPage(), // removed const
        '/terms': (context) => TermsAcceptancePage(), // removed const
        '/account-created': (context) => AccountCreatedPage(), // removed const
        '/available-units': (context) => AvailableUnitsPage(), // removed const
        '/extras-selection': (context) => ExtrasSelectionPage(), // removed const
        '/application-summary': (context) => ApplicationSummaryPage(), // removed const
      },
    );
  }
}