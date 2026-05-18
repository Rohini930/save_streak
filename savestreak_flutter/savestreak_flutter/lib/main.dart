import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/streak_provider.dart';
import 'providers/expense_provider.dart';
import 'screens/home_screen.dart';
import 'services/database_service.dart';
import 'services/sms_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService.instance.database; // Initialize DB
  runApp(const SaveStreakApp());
}

class SaveStreakApp extends StatelessWidget {
  const SaveStreakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StreakProvider()..load()),
        ChangeNotifierProvider(
          create: (_) {
            final p = ExpenseProvider()..load();
            // Wire native SMS bridge → expense provider
            SmsService.instance.onSmsParsed = (sender, body, amount) {
              if (amount != null) {
                p.addExpenseFromSms(sender: sender, body: body, amount: amount);
              }
            };
            SmsService.instance.start();
            return p;
          },
        ),
      ],
      child: MaterialApp(
        title: 'SaveStreak',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const HomeScreen(),
      ),
    );
  }
}
