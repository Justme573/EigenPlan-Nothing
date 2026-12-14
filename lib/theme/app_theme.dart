import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show appFlavor;
import 'package:your_schedule/theme/bts_theme.dart';
import 'package:your_schedule/theme/nothing_theme.dart';

ThemeData appTheme(Brightness brightness) =>
    appFlavor == 'bts' ? btsTheme(brightness) : nothingTheme(brightness);