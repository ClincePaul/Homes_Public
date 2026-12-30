class BlockHistoryModel {
  final bool success;
  final int httpStatus;
  final String message;
  final BlockHistoryData data;

  BlockHistoryModel({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory BlockHistoryModel.fromJson(Map<String, dynamic> json) {
    return BlockHistoryModel(
      success: json['success'] ?? false,
      httpStatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: BlockHistoryData.fromJson(json['data'] ?? {}),
    );
  }
}



class BlockHistoryData {
  final List<BlockHistoryItem> allDoctorList;

  BlockHistoryData({required this.allDoctorList});

  factory BlockHistoryData.fromJson(Map<String, dynamic> json) {
    return BlockHistoryData(
      allDoctorList: (json['alldoctorlist'] as List? ?? [])
          .map((e) => BlockHistoryItem.fromJson(e))
          .toList(),
    );
  }
}




class BlockHistoryItem {
  final String hosuBlockingNature;
  final String blockType;
  final String blockReason;
  final String blockedUserName;
  final String blockEntryDate;

  final String? unblockReason;
  final String? unblockedUserName;
  final String? unblockEntryDate;
  final String? blockUpto;

  BlockHistoryItem({
    required this.hosuBlockingNature,
    required this.blockType,
    required this.blockReason,
    required this.blockedUserName,
    required this.blockEntryDate,
    this.unblockReason,
    this.unblockedUserName,
    this.unblockEntryDate,
    this.blockUpto,
  });

  factory BlockHistoryItem.fromJson(Map<String, dynamic> json) {
    return BlockHistoryItem(
      hosuBlockingNature: json['hosublockingnature'] ?? '',
      blockType: json['blocktype'] ?? '',
      blockReason: json['blockreason'] ?? '',
      blockedUserName: json['blockedusername'] ?? '',
      blockEntryDate:json['blockentrydate'] ?? '',
      unblockReason: json['unblockreason'],
      unblockedUserName: json['unblockedusername'],
      unblockEntryDate: json['unblockentrydate'] ?? '_',
      blockUpto: json['blockupto'],
    );
  }
}
