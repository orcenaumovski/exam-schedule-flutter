import 'package:exam_schedule_app/models/exam.dart';
import 'package:exam_schedule_app/utils/date_time_formatters.dart';
import 'package:exam_schedule_app/widgets/info_row.dart';
import 'package:material_ui/material_ui.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({super.key, required this.exam, required this.onTap});

  final Exam exam;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.dateTime.isBefore(DateTime.now());
    final Color accentColor = isPast
        ? const Color(0xFFC62828)
        : const Color(0xFF2E7D32);
    final Color cardColor = isPast
        ? const Color(0xFFFFEBEE)
        : const Color(0xFFE8F5E9);

    return Card(
      key: ValueKey<String>('exam-card-${exam.subjectName}'),
      color: cardColor,
      elevation: 2,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1F2937),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      isPast ? 'Поминат' : 'Иден',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              InfoRow(
                icon: Icons.calendar_month_outlined,
                label: 'Датум',
                value: formatExamDate(exam.dateTime),
                iconColor: accentColor,
              ),
              const SizedBox(height: 12),
              InfoRow(
                icon: Icons.access_time,
                label: 'Време',
                value: formatExamTime(exam.dateTime),
                iconColor: accentColor,
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Expanded(
                    child: InfoRow(
                      icon: Icons.meeting_room_outlined,
                      label: 'Простории',
                      value: exam.rooms.join(', '),
                      iconColor: accentColor,
                    ),
                  ),
                  Icon(Icons.chevron_right, color: accentColor),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
