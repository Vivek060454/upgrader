import 'package:flutter/material.dart';
import 'update_api_service.dart';
import 'update_dialog.dart';
import 'version_compare.dart';

class AppUpdateWrapper extends StatefulWidget {
  final Widget child;
  final String apiUrl;
  final String currentVersion;

  const AppUpdateWrapper({
    super.key,
    required this.child,
    required this.apiUrl,
    required this.currentVersion,
  });

  @override
  State<AppUpdateWrapper> createState() => _AppUpdateWrapperState();
}

class _AppUpdateWrapperState extends State<AppUpdateWrapper> {
  final _apiService = UpdateApiService();
  bool _checked = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_checked) {
      _checked = true;
      _checkForUpdate();
    }
  }

  Future<void> _checkForUpdate() async {
    final result = await _apiService.fetchUpdate(widget.apiUrl);
    if (result == null) return;

    final shouldUpdate = isUpdateRequired(
      result.latestVersion,
      widget.currentVersion,
    );

    if (shouldUpdate && mounted) {
      await showUpdateDialog(
        context: context,
        forceUpdate: result.forceUpdate,
        storeUrl: result.storeUrl,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
