import 'package:flutter/material.dart';
import 'package:flutter3_g3/enums/snack_bar_type.dart';
import 'package:flutter3_g3/utils/snackbar_type_extension.dart';

extension ContextExtension on BuildContext {
  void showSnackbar(
    String message, {
    SnackBarType type = SnackBarType.info,
    VoidCallback? onActionPressed,
    String? actionLabel,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: Colors.indigo[900])),
        backgroundColor: type.backgroundColor,
        margin: EdgeInsets.all(8),
        behavior: SnackBarBehavior.floating,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        action: actionLabel != null
            ? SnackBarAction(
                label: actionLabel,
                onPressed: onActionPressed ?? () {},
                backgroundColor: Colors.white,
                textColor: Colors.indigo[900],
              )
            : null,
      ),
    );
  }
}
