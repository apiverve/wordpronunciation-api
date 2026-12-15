/// Response models for the Word Pronunciation API.

/// API Response wrapper.
class WordpronunciationResponse {
  final String status;
  final dynamic error;
  final WordpronunciationData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WordpronunciationResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WordpronunciationResponse.fromJson(Map<String, dynamic> json) => WordpronunciationResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WordpronunciationData.fromJson(json['data']) : null,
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

/// Response data for the Word Pronunciation API.

class WordpronunciationData {
  String? word;
  String? pronounciation;
  String? ipa;
  List<WordpronunciationDataPronunciationsItem>? pronunciations;
  dynamic derivedFrom;

  WordpronunciationData({
    this.word,
    this.pronounciation,
    this.ipa,
    this.pronunciations,
    this.derivedFrom,
  });

  factory WordpronunciationData.fromJson(Map<String, dynamic> json) => WordpronunciationData(
      word: json['word'],
      pronounciation: json['pronounciation'],
      ipa: json['ipa'],
      pronunciations: (json['pronunciations'] as List?)?.map((e) => WordpronunciationDataPronunciationsItem.fromJson(e)).toList(),
      derivedFrom: json['derivedFrom'],
    );
}

class WordpronunciationDataPronunciationsItem {
  String? arpabet;
  String? ipa;

  WordpronunciationDataPronunciationsItem({
    this.arpabet,
    this.ipa,
  });

  factory WordpronunciationDataPronunciationsItem.fromJson(Map<String, dynamic> json) => WordpronunciationDataPronunciationsItem(
      arpabet: json['arpabet'],
      ipa: json['ipa'],
    );
}

class WordpronunciationRequest {
  String word;

  WordpronunciationRequest({
    required this.word,
  });

  Map<String, dynamic> toJson() => {
      'word': word,
    };
}
