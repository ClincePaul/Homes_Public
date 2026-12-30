class ChartTokenData {
  final bool success;
  final int httpstatus;
  final String message;
  final TokenData data;

  ChartTokenData({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory ChartTokenData.fromJson(Map<String, dynamic> json) {
    return ChartTokenData(
      success: json['success'] ?? false,
      httpstatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: TokenData.fromJson(json['data'] ?? {}),
    );
  }
}

class TokenData {
  final String title;
  final List<TokensArray> tokensArray;

  TokenData({
    required this.title,
    required this.tokensArray,
  });

  factory TokenData.fromJson(Map<String, dynamic> json) {
    var list = json['tokensArray'] as List? ?? [];

    return TokenData(
      title: json['title'] ?? '',
      tokensArray: list.map((e) => TokensArray.fromJson(e)).toList(),
    );
  }
}

class TokensArray {
  final String bookingtypename;
  final int bookingcount;
  final String? tokenColor;

  TokensArray({
    required this.bookingtypename,
    required this.bookingcount,
    this.tokenColor,
  });

  factory TokensArray.fromJson(Map<String, dynamic> json) {
    return TokensArray(
      bookingtypename: json['bookingtypename'] ?? '',
      bookingcount: json['bookingcount'] ?? 0,
      tokenColor: json['color']
    );
  }
}