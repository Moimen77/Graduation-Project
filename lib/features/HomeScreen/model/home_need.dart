import 'package:flutter/material.dart';

/// The eight need cards on the home screen, in design order: the first item
/// sits in the right column because the app runs right to left.
enum HomeNeed {
  hungry('أنا جعان', Icons.restaurant_outlined),
  thirsty('أنا عطشان', Icons.water_drop_outlined),
  medicine('عايز الدوا', Icons.medication_outlined),
  bathroom('عايز الحمام', Icons.bathtub_outlined),
  pain('حاسس بوجع', Icons.sentiment_dissatisfied_outlined),
  sleep('عايز أنام', Icons.dark_mode_outlined),
  cold('أنا بردان', Icons.thermostat),
  help('محتاج مساعدة', Icons.support_outlined);

  const HomeNeed(this.label, this.icon);

  /// Card label, exactly as written in the design.
  final String label;

  /// Material icon standing in for the design's own icon; the repo has no
  /// asset for these yet.
  final IconData icon;
}
