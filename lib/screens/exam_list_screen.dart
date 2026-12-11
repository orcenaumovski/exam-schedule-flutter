import 'package:exam_schedule_app/models/exam.dart';
import 'package:exam_schedule_app/screens/exam_detail_screen.dart';
import 'package:exam_schedule_app/widgets/exam_card.dart';
import 'package:exam_schedule_app/widgets/exam_count_badge.dart';
import 'package:material_ui/material_ui.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({
    super.key,
    required this.indexNumber,
    required this.exams,
  });

  final String indexNumber;
  final List<Exam> exams;

  @override
  Widget build(BuildContext context) {
    final List<Exam> sortedExams = List<Exam>.of(exams)
      ..sort(
        (Exam first, Exam second) => first.dateTime.compareTo(second.dateTime),
      );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Распоред за испити - $indexNumber',
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
        itemCount: sortedExams.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(height: 14),
        itemBuilder: (BuildContext context, int index) {
          final Exam exam = sortedExams[index];
          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) =>
                      ExamDetailScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(count: exams.length),
    );
  }
}
