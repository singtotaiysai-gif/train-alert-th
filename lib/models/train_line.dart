import 'package:flutter/material.dart';

class TrainLine {
  final String id;
  final String nameEn;
  final String nameTh;
  final Color color;
  final Color textColor;
  final String operator;
  final String abbreviation;

  const TrainLine({
    required this.id,
    required this.nameEn,
    required this.nameTh,
    required this.color,
    this.textColor = Colors.white,
    required this.operator,
    required this.abbreviation,
  });
}
