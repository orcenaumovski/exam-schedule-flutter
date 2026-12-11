import 'package:exam_schedule_app/data/exam_data.dart';
import 'package:exam_schedule_app/screens/exam_list_screen.dart';
import 'package:material_ui/material_ui.dart';

class ExamScheduleApp extends StatelessWidget {
  const ExamScheduleApp({super.key, required this.indexNumber});

  final String indexNumber;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3949AB)),
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF303F9F),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: ExamListScreen(indexNumber: indexNumber, exams: examSchedule),
    );
  }
}
