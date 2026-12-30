class CFormFileModel {
  final String? uri;
  final String? filename;
  final bool? uritype;
  final int? fileid;

  CFormFileModel({
    this.uri,
    this.filename,
    this.uritype,
    this.fileid,
  });

  factory CFormFileModel.fromJson(Map<String, dynamic> json) {
    return CFormFileModel(
      uri: json['uri'],
      filename: json['filename'],
      uritype: json['uritype'],
      fileid: json['fileid'],
    );
  }
}