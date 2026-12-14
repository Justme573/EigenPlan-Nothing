import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/services.dart' show appFlavor;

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

  static final bool _isBts = appFlavor == 'bts';

  static final CustomSubjectColor regularColor = _isBts
      ? const CustomSubjectColor('', Color(0xFF7C4DDB), Colors.white)
      : const CustomSubjectColor('', Color(0xFF3A3A3A), Colors.white);

  static final CustomSubjectColor examColor = _isBts
      ? const CustomSubjectColor('', Color(0xFFB3237A), Colors.white)
      : const CustomSubjectColor('', Color(0xFF7A0E12), Colors.white);

  static final CustomSubjectColor irregularColor = _isBts
      ? const CustomSubjectColor('', Color(0xFFB79CFF), Colors.black)
      : const CustomSubjectColor('', Color(0xFFB0B0B0), Colors.black);

  static final CustomSubjectColor cancelledColor = _isBts
      ? const CustomSubjectColor('', Color(0xFFE0457B), Colors.white)
      : const CustomSubjectColor('', Color(0xFFD71921), Colors.white);

  static final CustomSubjectColor emptyColor = _isBts
      ? const CustomSubjectColor('', Color(0xFF1D1330), Color(0xFF9A8AB8))
      : const CustomSubjectColor('', Color(0xFF1E1E1E), Color(0xFF888888));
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
