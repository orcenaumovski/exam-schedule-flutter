const List<String> _monthNames = <String>[
  'јануари',
  'февруари',
  'март',
  'април',
  'мај',
  'јуни',
  'јули',
  'август',
  'септември',
  'октомври',
  'ноември',
  'декември',
];

String formatExamDate(DateTime dateTime) {
  return '${dateTime.day} ${_monthNames[dateTime.month - 1]} ${dateTime.year}';
}

String formatExamTime(DateTime dateTime) {
  final String hour = dateTime.hour.toString().padLeft(2, '0');
  final String minute = dateTime.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

String formatExamCountdown(DateTime examDate, {DateTime? now}) {
  final DateTime reference = now ?? DateTime.now();
  final Duration difference = examDate.difference(reference);
  final Duration absoluteDifference = difference.abs();
  final int days = absoluteDifference.inDays;
  final int hours = absoluteDifference.inHours.remainder(24);
  final String duration = '$days дена, $hours часа';

  if (difference.isNegative) {
    return 'Испитот помина пред $duration';
  }

  return duration;
}
