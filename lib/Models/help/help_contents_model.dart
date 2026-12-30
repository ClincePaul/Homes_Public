class HelpContentsModel {
  final bool success;
  final int httpstatus;
  final String message;
  final HelpData data;

  HelpContentsModel({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory HelpContentsModel.fromJson(Map<String, dynamic> json) {
    return HelpContentsModel(
      success: json['success'] ?? false,
      httpstatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: HelpData.fromJson(json['data'] ?? {}),
    );
  }
}

class HelpData {
  final List<HelpOption> data;

  HelpData({required this.data});

  factory HelpData.fromJson(Map<String, dynamic> json) {
    return HelpData(
      data: (json['data'] as List? ?? [])
          .map((e) => HelpOption.fromJson(e))
          .toList(),
    );
  }
}

class HelpOption {
  final int code;
  final String optiondetailname;
  final int sumodule;
  final String modulename;
  final int suhelppolicytemplateassign;
  final String groupname;
  final String remarks;
  final int flag;
  final List<HelpTemplate> templates;

  HelpOption({
    required this.code,
    required this.optiondetailname,
    required this.sumodule,
    required this.modulename,
    required this.suhelppolicytemplateassign,
    required this.groupname,
    required this.remarks,
    required this.flag,
    required this.templates,
  });

  factory HelpOption.fromJson(Map<String, dynamic> json) {
    return HelpOption(
      code: json['code'] ?? 0,
      optiondetailname: json['optiondetailname'] ?? '',
      sumodule: json['sumodule'] ?? 0,
      modulename: json['modulename'] ?? '',
      suhelppolicytemplateassign:
          json['suhelppolicytemplateassign'] ?? 0,
      groupname: json['groupname'] ?? '',
      remarks: json['remarks'] ?? '',
      flag: json['flag'] ?? 0,
      templates: (json['templates'] as List? ?? [])
          .map((e) => HelpTemplate.fromJson(e))
          .toList(),
    );
  }
}

class HelpTemplate {
  final int suhelppolicytemplate;
  final String templatename;
  final int flag;
  final List<HelpPolicy> policies;

  HelpTemplate({
    required this.suhelppolicytemplate,
    required this.templatename,
    required this.flag,
    required this.policies,
  });

  factory HelpTemplate.fromJson(Map<String, dynamic> json) {
    return HelpTemplate(
      suhelppolicytemplate: json['suhelppolicytemplate'] ?? 0,
      templatename: json['templatename'] ?? '',
      flag: json['flag'] ?? 0,
      policies: (json['policies'] as List? ?? [])
          .map((e) => HelpPolicy.fromJson(e))
          .toList(),
    );
  }
}

class HelpPolicy {
  final int suhelppolicy;
  final String helpname;
  final int flag;
  final List<HelpDetail> details;

  HelpPolicy({
    required this.suhelppolicy,
    required this.helpname,
    required this.flag,
    required this.details,
  });

  factory HelpPolicy.fromJson(Map<String, dynamic> json) {
    return HelpPolicy(
      suhelppolicy: json['suhelppolicy'] ?? 0,
      helpname: json['helpname'] ?? '',
      flag: json['flag'] ?? 0,
      details: (json['details'] as List? ?? [])
          .map((e) => HelpDetail.fromJson(e))
          .toList(),
    );
  }
}

class HelpDetail {
  final int suhelppolicydetail;
  final String helpdescription;
  final String helpdescriptionsummary;
  final int helppriority;
  final String helpimage;
  final String helpvideo;
  final String helpaudio;
  final int flag;

  HelpDetail({
    required this.suhelppolicydetail,
    required this.helpdescription,
    required this.helpdescriptionsummary,
    required this.helppriority,
    required this.helpimage,
    required this.helpvideo,
    required this.helpaudio,
    required this.flag,
  });

  factory HelpDetail.fromJson(Map<String, dynamic> json) {
    return HelpDetail(
      suhelppolicydetail: json['suhelppolicydetail'] ?? 0,
      helpdescription: json['helpdescription'] ?? '',
      helpdescriptionsummary:
          json['helpdescriptionsummary'] ?? '',
      helppriority: json['helppriority'] ?? 0,
      helpimage: json['helpimage'] ?? '',
      helpvideo: json['helpvideo'] ?? '',
      helpaudio: json['helpaudio'] ?? '',
      flag: json['flag'] ?? 0,
    );
  }
}