
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'screens/kanban_board_screen.dart';
import 'services/api_service.dart';
import 'utils/theme.dart';
import 'utils/theme_provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        Provider(create: (_) => ApiService()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'KPI-DRIVE Канбан',
            theme: themeProvider.isDarkMode ? darkTheme : lightTheme,
            darkTheme: darkTheme,
            home: KanbanBoardScreen(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
