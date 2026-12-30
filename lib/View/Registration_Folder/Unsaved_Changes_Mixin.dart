
import 'package:flutter/material.dart';

mixin UnsavedChangesMixin<T extends StatefulWidget> on State<T> {
  bool _hasUnsavedChanges = false;
  FocusNode? _lastFocusedNode;

  Future<bool> onWillPop() async {
    if (_hasUnsavedChanges) {
      return await showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title:const Text('Unsaved Changes'),
              content: const Text('Do you want to Save the changes?'),
              actions: [
                TextButton(
                  onPressed: () {
                    // Just focus on the last edited text field
                    if (_lastFocusedNode != null) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        _lastFocusedNode!.requestFocus();
                      });
                    }
                    Navigator.of(context).pop(false); // Close dialog and don't pop the route
                  },
                  child:const Text('Yes'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(true); // Close dialog and pop the route
                  },
                  child:const Text('No'),
                ),
              ],
            ),
          ) ??
          false;
    }
    return true;
  }

  void markUnsavedChanges() {
    setState(() {
      _hasUnsavedChanges = true;
    });
  }

  void resetUnsavedChanges() {
    setState(() {
      _hasUnsavedChanges = false;
    });
  }

  void onFieldFocusChange(FocusNode focusNode) {
    // Track which field is currently focused
    if (focusNode.hasFocus) {
      _lastFocusedNode = focusNode;
    }
  }
}

