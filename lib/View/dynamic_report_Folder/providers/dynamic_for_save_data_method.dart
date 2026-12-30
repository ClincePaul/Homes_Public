import 'package:flutter/material.dart';
import 'package:homes/Models/dynamic_report_models/dynamic_report_save_model.dart';

// class DynamicFormMethod extends ChangeNotifier {
//   final Map<String, Map<String, dynamic>> _sections = {};

//   void updateSection(
//     String sectionName,
//     int hosureportdetail,
//     String key,
//     dynamic value,
//   ) {
//     // Ensure section exists
//     _sections.putIfAbsent(
//       sectionName,
//       () => {"sectionName": sectionName},
//     );

//     final section = _sections[sectionName]!;

//     // ===============================
//     // ✅ NORMALIZE INPUT
//     // ===============================
//     dynamic fieldValue;
//     int? stepperValue;

//     if (value is Map) {
//       fieldValue = value['value'];
//       stepperValue = value['stepper'] as int?;
//     } else {
//       fieldValue = value;
//     }

//     // ===============================
//     // ✅ EMPTY CHECK
//     // ===============================
//     final isEmptyValue = fieldValue == null ||
//         (fieldValue is String && fieldValue.trim().isEmpty);

//     if (isEmptyValue) {
//       // Remove value
//       section.remove(key);

//       // Remove stepper too (IMPORTANT FIX)
//       section.remove("stepper$key");

//     } else {
//       // Store value
//       section[key] = fieldValue;

//       // Store stepper ONLY if exists
//       if (stepperValue != null) {
//          section["stepper$key"] = stepperValue;
//       }
//     }

//     // ===============================
//     // ✅ CLEAN EMPTY SECTION
//     // ===============================
//     if (section.length <= 1) {
//       _sections.remove(sectionName);
//     }

//     notifyListeners();
//   }

//   /// Clean structured output
//   List<Map<String, dynamic>> get details {
//     return _sections.values.toList();
//   }

//   /// Final model
//   DynamicReportFormModel get model {
//     return DynamicReportFormModel(
//       details: details,
//     );
//   }

//   /// Clear everything (refresh/reset)
//   void clear() {
//     _sections.clear();
//     notifyListeners();
//   }

//   /// Optional helper
//   bool get isEmpty => _sections.isEmpty;
// }

// class DynamicFormMethod extends ChangeNotifier {
//   final Map<String, Map<String, dynamic>> _sections = {};

//   void updateSection(
//     String sectionName,
//     int hosuReportDetail,
//     String displayvalue,
//     String labelText,
//     String key,
//     dynamic value,
//   ) {
//     /// UNIQUE SECTION KEY
//     final uniqueKey = "$sectionName-$hosuReportDetail";

//     /// CREATE SECTION
//     _sections.putIfAbsent(
//       uniqueKey,
//       () => {
//         "sectionName": sectionName,
//         "hosureportdetail": hosuReportDetail,
//       },
//     );

//     final section = _sections[uniqueKey]!;

//     dynamic fieldValue;
//     int? stepperValue;

//     if (value is Map) {
//       fieldValue = value['value'];
//       stepperValue = value['stepper'];
//     } else {
//       fieldValue = value;
//     }

//     final isEmptyValue = fieldValue == null ||
//         (fieldValue is String && fieldValue.trim().isEmpty);

//     if (isEmptyValue) {
//       section.remove(key);
//       section.remove("stepper$key");
//     } else {
//       section[key] = fieldValue;

//       if (stepperValue != null) {
//         section["stepper$key"] = stepperValue;
//       }
//     }

//     /// REMOVE EMPTY SECTION
//     if (section.length <= 2) {
//       _sections.remove(uniqueKey);
//     }

//     notifyListeners();
//   }

//   List<Map<String, dynamic>> get details {
//     return _sections.values.toList();
//   }

//   void clear() {
//     _sections.clear();
//     notifyListeners();
//   }
// }

class DynamicFormMethod extends ChangeNotifier {
  final Map<String, Map<String, dynamic>> _sections = {};

  void updateSection({
    required String sectionName,
    required int sectionCode,
    required int hosuReportDetail,
    required String displayvalue,
    required String labelText,
    required String key,
    required dynamic value,
  }) {
    /// UNIQUE SECTION KEY
    final uniqueKey = "$sectionName-$hosuReportDetail";

    /// CREATE SECTION
    _sections.putIfAbsent(
      uniqueKey,
      () => {
        "sectionName": sectionName,
        "sectioncode" :sectionCode,
        "hosureportdetail": hosuReportDetail,
        /// ✅ ADD THESE TWO (IMPORTANT)
        "displayvalue": displayvalue,
        "labelText": labelText,
      },
    );

    final section = _sections[uniqueKey]!;

    dynamic fieldValue;
    int? stepperValue;

    if (value is Map) {
      fieldValue = value['value'];
      stepperValue = value['stepper'];
    } else {
      fieldValue = value;
    }

    final isEmptyValue = fieldValue == null ||
        (fieldValue is String && fieldValue.trim().isEmpty);

    if (isEmptyValue) {
      section.remove(key);
      section.remove("stepper$key");
    } else {
      section[key] = fieldValue;

      if (stepperValue != null) {
        section["stepper$key"] = stepperValue;
      }
    }

    /// REMOVE EMPTY SECTION
    if (section.length <= 4) {
      _sections.remove(uniqueKey);
    }

    notifyListeners();
  }

  List<Map<String, dynamic>> get details {
    return _sections.values.toList();
  }

  void clear() {
    _sections.clear();
    notifyListeners();
  }
}
