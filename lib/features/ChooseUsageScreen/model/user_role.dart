import 'package:flutter/material.dart';

enum UserRole {
  patient('مريض', 'أعبر عن احتياجي وأتابع تماريني', Icons.favorite_rounded),
  companion('مرافق', 'أساعد وأتابع يوم بيوم', Icons.volunteer_activism_rounded),
  doctor('دكتور', 'أتابع الحالات والتقدم', Icons.medical_services_rounded);

  const UserRole(this.title, this.subtitle, this.icon);

  final String title;

  /// One line under the title, as written in the design.
  final String subtitle;

  /// Icon shown in the tinted circle on the card.
  final IconData icon;
}
