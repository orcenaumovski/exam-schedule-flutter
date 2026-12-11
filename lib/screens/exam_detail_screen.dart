import 'package:exam_schedule_app/models/exam.dart';
import 'package:exam_schedule_app/utils/date_time_formatters.dart';
import 'package:exam_schedule_app/widgets/info_row.dart';
import 'package:material_ui/material_ui.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key, required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.dateTime.isBefore(DateTime.now());
    final Color accentColor = isPast ? const Color(0xFFC62828) : const Color(0xFF2E7D32);
    final Color statusBackground = isPast ? const Color(0xFFFFEBEE) : const Color(0xFFE8F5E9);

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испитот')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Card(
              elevation: 2,
              clipBehavior: Clip.antiAlias,
              child: Container(
                padding: const EdgeInsets.all(22),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: <Color>[Color(0xFF3949AB), Color(0xFF5C6BC0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    const Icon(
                      Icons.school_outlined,
                      size: 44,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      exam.subjectName,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    InfoRow(
                      icon: Icons.calendar_month_outlined,
                      label: 'Датум на испит',
                      value: formatExamDate(exam.dateTime),
                    ),
                    const Divider(height: 30),
                    InfoRow(
                      icon: Icons.access_time,
                      label: 'Време',
                      value: formatExamTime(exam.dateTime),
                    ),
                    const Divider(height: 30),
                    InfoRow(
                      icon: Icons.meeting_room_outlined,
                      label: 'Простории',
                      value: exam.rooms.join(', '),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: statusBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: accentColor.withValues(alpha: 0.35)),
              ),
              child: Column(
                children: <Widget>[
                  Icon(
                    isPast ? Icons.history : Icons.hourglass_bottom,
                    color: accentColor,
                    size: 34,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isPast ? 'Статус на испитот' : 'Преостанато време',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatExamCountdown(exam.dateTime),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
