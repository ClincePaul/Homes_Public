List<Map<String, dynamic>> formatReportJson(
  List<Map<String, dynamic>> details,
) {

  final Map<String, List<Map<String, dynamic>>> groupedData = {};

  for (final item in details) {

    final sectionName = item['sectionName'];
    if (sectionName == null) continue;

    groupedData.putIfAbsent(sectionName, () => []);

    final Map<String, dynamic> child =
        Map<String, dynamic>.from(item);

    child.remove('sectionName');

    /// FIND stepperXXX KEY
    String? stepperKey;
    for (final key in child.keys) {
      if (key.startsWith('stepper')) {
        stepperKey = key;
        break;
      }
    }

    final Map<String, dynamic> newEntry = {};

    /// ✅ KEEP THESE 3 FIELDS
    newEntry['hosureportdetail'] = child['hosureportdetail'];
    newEntry['labelText'] = child['labelText'];
    newEntry['displayvalue'] = child['displayvalue'];

    /// Convert stepper -> order
    if (stepperKey != null) {
      newEntry['order'] = child[stepperKey];
    }

    /// Take dynamic field value
    final otherKeys = child.keys
        .where((k) =>
            k != 'hosureportdetail' &&
            k != 'labelText' &&
            k != 'displayvalue' &&
            k != stepperKey)
        .toList();

    if (otherKeys.isNotEmpty) {
      final otherKey = otherKeys.first;
      newEntry['fieldvalue'] = child[otherKey];
    }

    groupedData[sectionName]!.add(newEntry);
  }

  /// FINAL RESULT
  final List<Map<String, dynamic>> formattedList = [];

  groupedData.forEach((sectionName, sectionDetails) {
    formattedList.add({
      "sectionname": sectionName,
      "sectiondetails": sectionDetails,
    });
  });

  return formattedList;
}