// to add function to convert the date and time to epoch time

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateUtils on DateTime {
  int dateOnly() {
    var newDate = DateTime(year, month, day);
    return newDate.millisecondsSinceEpoch;
  }


  String formatDate() {
    final DateFormat formatter = DateFormat('EEE yyyy - MMM - dd');
    return formatter.format(this);
  }
}

extension TimeUtils on TimeOfDay {
  int timeOnly() {
    var newTime = DateTime(hour, minute);
    return newTime.millisecondsSinceEpoch;
  }

  String formatTime() {
    final DateFormat formatter = DateFormat('HH:mm a');
    return formatter.format(DateTime(0, 0, 0, hour, minute));
  }
}

extension FormatTime on int {
  String formatTime() {
    final DateFormat formatter = DateFormat('HH : mm a');
    return formatter.format(DateTime.fromMillisecondsSinceEpoch(this));
  }

  String formatDate() {
    final DateFormat formatter = DateFormat('yyyy - MMM - dd');
    return formatter.format(DateTime.fromMillisecondsSinceEpoch(this));
  }
}
