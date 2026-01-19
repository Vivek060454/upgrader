import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> showUpdateDialog({
  required BuildContext context,
  required bool forceUpdate,
  required String storeUrl,
}) async {
  await showDialog(
    context: context,
    barrierDismissible: !forceUpdate,
    builder: (_) => WillPopScope(
      onWillPop: () async => !forceUpdate,
      child: AlertDialog(
        title: const Text('Update Required'),
        content: const Text(
          'A newer version of the app is available. Please update to continue.',
        ),
        actions: [
          if (!forceUpdate)
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Later'),
            ),
          ElevatedButton(
            onPressed: () async {
              await launchUrl(
                Uri.parse(storeUrl),
                mode: LaunchMode.externalApplication,
              );
            },
            child: const Text('Update'),
          ),
        ],
      ),
    ),
  );
}
