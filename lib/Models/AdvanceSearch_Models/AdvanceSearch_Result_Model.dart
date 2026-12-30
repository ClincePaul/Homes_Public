
class SearchCardModel {
  final String id;
  final String name;
  final String detail;
  final String description;
  final String imageUrl;
  final List<ExpandedContent> expandedContent;
  final String backgroundColor;
  final String fontColor;
  final String fontType;

  SearchCardModel({
    required this.id,
    required this.name,
    required this.detail,
    required this.description,
    required this.imageUrl,
    required this.expandedContent,
    required this.backgroundColor,
    required this.fontColor,
    required this.fontType,
  });

  factory SearchCardModel.fromJson(Map<String, dynamic> json) {
    return SearchCardModel(
      id: json['id'],
      name: json['name'],
      detail: json['detail'],
      description: json['description'] ??'',
      imageUrl: json['imageUrl'] ?? '',
      expandedContent: (json['expandedcontent'] as List<dynamic>)
          .map((e) => ExpandedContent.fromJson(e))
          .toList(),
      backgroundColor: json['backgroundColor'] ?? '',
      fontColor: json['fontcolor'] ?? '',
      fontType: json['fonttype'] ?? '',
    );
  }
}

class ExpandedContent {
  final String expandLabel;
  final String? expandData;

  ExpandedContent({
    required this.expandLabel,
    this.expandData,
  });

  factory ExpandedContent.fromJson(Map<String, dynamic> json) {
    return ExpandedContent(
      expandLabel: json['expandlabel'] ?? '',
      expandData: json['expanddata'],
    );
  }
}
