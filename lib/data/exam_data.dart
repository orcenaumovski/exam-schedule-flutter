import 'package:exam_schedule_app/models/exam.dart';

final List<Exam> examSchedule = <Exam>[
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 11, 24, 9),
    rooms: <String>['Лаб. 2', 'Лаб. 3'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 12, 4, 12),
    rooms: <String>['Амфитеатар МФ'],
  ),
  Exam(
    subjectName: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2026, 12, 10, 10, 30),
    rooms: <String>['Лаб. 12', 'Лаб. 13'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 12, 15, 9),
    rooms: <String>['Амфитеатар ФИНКИ'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи и безбедност',
    dateTime: DateTime(2026, 12, 18, 14),
    rooms: <String>['Лаб. 138', 'Лаб. 200В'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 12, 10),
    rooms: <String>['Лаб. 2'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 16, 12),
    rooms: <String>['Амфитеатар ФИНКИ', 'Амфитеатар МФ'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2027, 1, 21, 9, 30),
    rooms: <String>['Лаб. 117'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 27, 13),
    rooms: <String>['Лаб. 138', 'Лаб. 215'],
  ),
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 2, 3, 11),
    rooms: <String>['Амфитеатар МФ'],
  ),
];
