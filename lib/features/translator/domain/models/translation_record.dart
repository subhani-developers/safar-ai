import 'package:json_annotation/json_annotation.dart';

part 'translation_record.g.dart';

@JsonSerializable()
class TranslationRecord {
  const TranslationRecord({
    required this.sourceText,
    required this.translatedText,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.createdAt,
    this.isFavorite = false,
  });

  final String sourceText;
  final String translatedText;
  final String sourceLanguage;
  final String targetLanguage;
  final DateTime createdAt;
  final bool isFavorite;

  factory TranslationRecord.fromJson(Map<String, dynamic> json) {
    return _$TranslationRecordFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TranslationRecordToJson(this);
}
