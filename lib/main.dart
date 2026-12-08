import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constants.dart';
import 'screens/home_screen.dart';
import 'screens/notification_screen.dart';

void main() => runApp(const HeelNoteApp());

class HeelNoteApp extends StatelessWidget {
  const HeelNoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: APP_NAME,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: FB_PRIMARY,
          appBarTheme: const AppBarTheme(
            backgroundColor: FB_PRIMARY,
            foregroundColor: FB_TEXT_PRIMARY,
            elevation: 0,
          ),
          dividerColor: FB_SECONDARY,
          colorScheme: ColorScheme.dark(
            primary: FB_LIGHT_PRIMARY,
            secondary: FB_DARK_PRIMARY,
            surface: FB_SECONDARY,
            onSurface: FB_TEXT_PRIMARY,
          ),
        ),
        home: const HomeScreen(),
        routes: {'/notifications': (context) => const NotificationScreen()},
      ),
    );
  }
}
