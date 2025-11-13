import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/themes/app_color.dart';
import 'package:flutter/material.dart';

class SnackbarUtils {
  static void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: DstsweColor.successColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: DstsweColor.errorColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
