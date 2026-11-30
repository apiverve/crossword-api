/// Response models for the Crossword Generator API.

/// API Response wrapper.
class CrosswordResponse {
  final String status;
  final dynamic error;
  final CrosswordData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CrosswordResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CrosswordResponse.fromJson(Map<String, dynamic> json) => CrosswordResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CrosswordData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Crossword Generator API.

class CrosswordData {
  num? size;
  String? difficulty;
  String? theme;
  List<List<String?>>? grid;
  List<CrosswordDataAcrossItem>? across;
  List<CrosswordDataDownItem>? down;
  num? wordCount;
  String? html;
  CrosswordDataImage? image;
  CrosswordDataSolutionimage? solutionImage;

  CrosswordData({
    this.size,
    this.difficulty,
    this.theme,
    this.grid,
    this.across,
    this.down,
    this.wordCount,
    this.html,
    this.image,
    this.solutionImage,
  });

  factory CrosswordData.fromJson(Map<String, dynamic> json) => CrosswordData(
      size: json['size'],
      difficulty: json['difficulty'],
      theme: json['theme'],
      grid: json['grid'] == null ? null : (json['grid'] as List).map((e0) => (e0 as List).map((e1) => e1 as String?).toList()).toList(),
      across: (json['across'] as List?)?.map((e) => CrosswordDataAcrossItem.fromJson(e)).toList(),
      down: (json['down'] as List?)?.map((e) => CrosswordDataDownItem.fromJson(e)).toList(),
      wordCount: json['wordCount'],
      html: json['html'],
      image: json['image'] != null ? CrosswordDataImage.fromJson(json['image']) : null,
      solutionImage: json['solutionImage'] != null ? CrosswordDataSolutionimage.fromJson(json['solutionImage']) : null,
    );
}

class CrosswordDataAcrossItem {
  num? number;
  String? clue;
  String? answer;
  num? length;

  CrosswordDataAcrossItem({
    this.number,
    this.clue,
    this.answer,
    this.length,
  });

  factory CrosswordDataAcrossItem.fromJson(Map<String, dynamic> json) => CrosswordDataAcrossItem(
      number: json['number'],
      clue: json['clue'],
      answer: json['answer'],
      length: json['length'],
    );
}

class CrosswordDataDownItem {
  num? number;
  String? clue;
  String? answer;
  num? length;

  CrosswordDataDownItem({
    this.number,
    this.clue,
    this.answer,
    this.length,
  });

  factory CrosswordDataDownItem.fromJson(Map<String, dynamic> json) => CrosswordDataDownItem(
      number: json['number'],
      clue: json['clue'],
      answer: json['answer'],
      length: json['length'],
    );
}

class CrosswordDataImage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  CrosswordDataImage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory CrosswordDataImage.fromJson(Map<String, dynamic> json) => CrosswordDataImage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class CrosswordDataSolutionimage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  CrosswordDataSolutionimage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory CrosswordDataSolutionimage.fromJson(Map<String, dynamic> json) => CrosswordDataSolutionimage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class CrosswordRequest {
  String? size;
  String? theme;
  String? difficulty;
  bool? image;
  bool? solutionImage;

  CrosswordRequest({
    this.size,
    this.theme,
    this.difficulty,
    this.image,
    this.solutionImage,
  });

  Map<String, dynamic> toJson() => {
      if (size != null) 'size': size,
      if (theme != null) 'theme': theme,
      if (difficulty != null) 'difficulty': difficulty,
      if (image != null) 'image': image,
      if (solutionImage != null) 'solutionImage': solutionImage,
    };
}
