import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'custom_subject_color.freezed.dart';
part 'custom_subject_color.g.dart';

@freezed
abstract class CustomSubjectColor with _$CustomSubjectColor {
  const factory CustomSubjectColor(
    String courseKey,
    @ColorConverter() Color color,
    @ColorConverter() Color textColor,
  ) = _CustomSubjectColor;

  const CustomSubjectColor._();

  factory CustomSubjectColor.fromJson(Map<String, dynamic> json) =>
      _$CustomSubjectColorFromJson(json);

  static const CustomSubjectColor regularColor = CustomSubjectColor(
    '',
    Color(0xFF3A3A3A),
    Colors.white,
  );
  static const CustomSubjectColor examColor = CustomSubjectColor(
    '',
    Color(0xFF7A0E12),
    Colors.white,
  );
  static const CustomSubjectColor irregularColor = CustomSubjectColor(
    '',
    Color(0xFFB0B0B0),
    Colors.black,
  );
  static const CustomSubjectColor cancelledColor = CustomSubjectColor(
    '',
    Color(0xFFD71921),
    Colors.white,
  );
  static const CustomSubjectColor emptyColor = CustomSubjectColor(
    '',
    Color(0xFF1E1E1E),
    Color(0xFF888888),
  );
}

class ColorConverter extends JsonConverter<Color, int> {
  const ColorConverter();

  @override
  Color fromJson(int json) {
    return Color(json);
  }

  @override
  int toJson(Color object) {
    //
    return object.toARGB32();
  }
}
