
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

Future<void> showCustomMonthPicker({
  required BuildContext context,
  required Function(DateTime fromDate, DateTime toDate) onMonthSelected,
  DateTime? initialDate,
}) async {
  final DateTime now = DateTime.parse(CoreConsts.currentdate);
  final DateTime lastAllowed = DateTime(now.year + 1, 12, 31);

  final DateTime? picked = await showMonthPicker(
    context: context,
    initialDate: initialDate ?? now,
    firstDate: DateTime(now.year, now.month),
    lastDate: lastAllowed,
  );

  if (picked != null) {
    final fromDate = _calculateFromDate(picked, now);
    final toDate = DateTime(picked.year, picked.month + 1, 0);
    onMonthSelected(fromDate, toDate);
  }
}

DateTime _calculateFromDate(DateTime picked, DateTime now) {
  int day = (picked.year == now.year && picked.month == now.month)
      ? now.day
      : 1;

  final lastDay = DateTime(picked.year, picked.month + 1, 0).day;
  if (day > lastDay) day = lastDay;

  return DateTime(picked.year, picked.month, day);
}
