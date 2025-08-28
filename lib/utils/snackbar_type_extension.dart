import 'package:flutter/material.dart';
import 'package:flutter3_g3/enums/snack_bar_type.dart';

extension SnackbarTypeExtension on SnackBarType {
  Color get backgroundColor {
    switch (this) {
      case SnackBarType.info:
        return Colors.blue[200]!; // Blue
      case SnackBarType.success:
        return Colors.green[200]!; // Green
      case SnackBarType.warning:
        return Colors.amber[200]!; // Amber
      case SnackBarType.error:
        return Colors.red[200]!; //  Red
      case SnackBarType.question:
        return Colors.grey[200]!; // Grey
    }
  }
}
