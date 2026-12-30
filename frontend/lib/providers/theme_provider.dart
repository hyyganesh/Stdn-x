import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Global light/dark theme mode provider.
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);
