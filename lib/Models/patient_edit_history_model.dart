class EditHistoryResponse {
  final bool success;
  final int httpStatus;
  final String message;
  final EditHistoryData data;

  EditHistoryResponse({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory EditHistoryResponse.fromJson(Map<String, dynamic> json) {
    return EditHistoryResponse(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: EditHistoryData.fromJson(json['data']),
    );
  }
}



class EditHistoryData {
  final List<EditHistoryItem> historyList;

  EditHistoryData({required this.historyList});

  factory EditHistoryData.fromJson(Map<String, dynamic> json) {
    return EditHistoryData(
      historyList: (json['data'] as List)
          .map((e) => EditHistoryItem.fromJson(e))
          .toList(),
    );
  }
}



class EditHistoryItem {
  final String entryDate;
  final String userName;
  final String pdfFile;

  EditHistoryItem({
    required this.entryDate,
    required this.userName,
    required this.pdfFile,
  });

  factory EditHistoryItem.fromJson(Map<String, dynamic> json) {
    return EditHistoryItem(
      entryDate: json['entrydate'],
      userName: json['username'],
      pdfFile: json['pdffile'],
    );
  }
}
