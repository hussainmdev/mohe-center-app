import 'package:fluent_ui/fluent_ui.dart';

class TableColSpec {
  final String label;
  final int flex;
  final TextAlign alignment;

  const TableColSpec({
    required this.label,
    required this.flex,
    this.alignment = TextAlign.start,
  });
}