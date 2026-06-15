part of 'translation_record.dart';

TranslationRecord _$TranslationRecordFromJson(Map<String, dynamic> json) {
  return TranslationRecord(
    sourceText: json['sourceText'] as String,
    translatedText: json['translatedText'] as String,
    sourceLanguage: json['sourceLanguage'] as String,
    targetLanguage: json['targetLanguage'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    isFavorite: json['isFavorite'] as bool? ?? false,
  );
}

Map<String, dynamic> _$TranslationRecordToJson(TranslationRecord instance) {
  return <String, dynamic>{
    'sourceText': instance.sourceText,
    'translatedText': instance.translatedText,
    'sourceLanguage': instance.sourceLanguage,
    'targetLanguage': instance.targetLanguage,
    'createdAt': instance.createdAt.toIso8601String(),
    'isFavorite': instance.isFavorite,
  };
}
