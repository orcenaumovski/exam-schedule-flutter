import 'package:exam_schedule_app/app.dart';
import 'package:exam_schedule_app/utils/date_time_formatters.dart';
import 'package:exam_schedule_app/widgets/exam_card.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('прикажува наслов, испити и вкупен број', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp(indexNumber: '123456'));

    expect(find.text('Распоред за испити - 123456'), findsOneWidget);
    expect(find.text('Вкупно испити: 10'), findsOneWidget);

    final ExamCard firstCard = tester.widget<ExamCard>(
      find.byType(ExamCard).first,
    );
    expect(firstCard.exam.subjectName, 'Алгоритми и податочни структури');
  });

  testWidgets('отвора детален преглед при клик на картичка', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp(indexNumber: '123456'));

    await tester.tap(find.byType(ExamCard).first);
    await tester.pumpAndSettle();

    expect(find.text('Детали за испитот'), findsOneWidget);
    expect(find.text('Датум на испит'), findsOneWidget);
    expect(find.text('Простории'), findsOneWidget);
  });

  test('го форматира преостанатото време во денови и часови', () {
    final String result = formatExamCountdown(
      DateTime(2027, 1, 3, 12),
      now: DateTime(2027, 1, 1, 10),
    );

    expect(result, '2 дена, 2 часа');
  });
}
