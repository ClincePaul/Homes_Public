//convrt date from 2001-01-19 to 10/01/2001 not includes time 
String formatDateToDDMMYYYY(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  final year = date.year.toString();
  return '$day/$month/$year';
}
//how to use ?
  //_dateController.text = formatDateToDDMMYYYY(data.billDate);






//convrt date from 2001-01-19 to 10/01/2001 includes time too
String formatDateTimeToDDMMYYYYHHMM12(DateTime dateTime) {
  final localDateTime = dateTime.toLocal();

  final day = localDateTime.day.toString().padLeft(2, '0');
  final month = localDateTime.month.toString().padLeft(2, '0');
  final year = localDateTime.year.toString();

  int hour = localDateTime.hour % 12;
  hour = hour == 0 ? 12 : hour;

  final hourStr = hour.toString().padLeft(2, '0'); // ✅ leading zero
  final minuteStr =
      localDateTime.minute.toString().padLeft(2, '0'); // ✅ leading zero

  return '$day/$month/$year $hourStr:$minuteStr';
}

// how to use?
//  String isoDateTime = formatDateTimeToDDMMYYYYHHMM12(data.billDate););








//------------------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------------------




//convrt date from  10/01/2001  to 2001-01-19 not includes time

String convertDDMMYYYYToISO(String dateStr) {
  // Split the string by space and take only the date part before the time
  final dateWithoutTime = dateStr.split(' ')[0];  // Get the part before the space

  // Split the date into day, month, and year
  final parts = dateWithoutTime.split('/');
  
  // Check if the date format is valid (must have 3 parts: day, month, year)
  if (parts.length != 3) return '';  // Invalid format
  
  final day = parts[0].padLeft(2, '0');   // Ensure day is 2 digits
  final month = parts[1].padLeft(2, '0'); // Ensure month is 2 digits
  final year = parts[2];
  
  // Return the date in ISO format (yyyy-MM-dd)
  return '$year-$month-$day';
}

//how to use ?
  //String isoDate = convertDDMMYYYYToISO('19/01/2001'); // "2001-01-19";






// convrt date from  10/01/2001  to 2001-01-19 not includes time 19/01/2001 14:35 → 2001-01-19 14:35:00
String convertDDMMYYYYHHMMToISO(String dateTimeStr) {
  final parts = dateTimeStr.split(' ');
  if (parts.length != 2) return '';

  final dateParts = parts[0].split('/');
  final timeParts = parts[1].split(':');

  if (dateParts.length != 3 || timeParts.length != 2) return '';

  final day = dateParts[0];
  final month = dateParts[1];
  final year = dateParts[2];

  final hour = timeParts[0];
  final minute = timeParts[1];

  return '$year-$month-$day $hour:$minute:00';
}

// how to use?
//  String isoDateTime = convertDDMMYYYYHHMMToISO('19/01/2001 14:35');









// convrt date from  2001-01-19  to 2026-01-13T11:01:00.000
String convertDateToDateTime(String date) {
  try {
    DateTime parsedDate;

    // Replace space with T if it exists
    String dateStr = date.contains('T') ? date : date.replaceAll(' ', 'T');

    // Try parsing; if no time is provided, default to 00:00:00
    if (dateStr.length == 10) {
      // Only date, append 00:00:00
      dateStr = "${dateStr}T00:00:00";
    }

    parsedDate = DateTime.parse(dateStr);

    // Format exactly as yyyy-MM-ddTHH:mm:ss
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${parsedDate.year}-${twoDigits(parsedDate.month)}-${twoDigits(parsedDate.day)}"
           "T${twoDigits(parsedDate.hour)}:${twoDigits(parsedDate.minute)}:${twoDigits(parsedDate.second)}";
  } catch (e) {
    // Fallback if parsing fails
    return "${date}T00:00:00";
  }
}
//how to use?
//    print(convertDateToDateTime("2025-12-29"));        // 2025-12-29T00:00:00
// print(convertDateToDateTime("2025-12-29 11:01"));  // 2025-12-29T11:01:00
// print(convertDateToDateTime("2025-12-29T11:01"));  // 2025-12-29T11:01:00





// convrt date from  2026-01-13T11:01:00.000  to 2001-01-19 
String extractDateOnly(String dateTimeStr) {
  try {
    final parsed = DateTime.parse(dateTimeStr);
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${parsed.year}-${twoDigits(parsed.month)}-${twoDigits(parsed.day)}";
  } catch (e) {
    return '';
  }
}
