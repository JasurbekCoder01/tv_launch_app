import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:installed_apps/app_info.dart';

class AppIconWidget extends StatefulWidget {
  final AppInfo app;
  final double size;

  const AppIconWidget({super.key, required this.app, this.size = 64});

  @override
  State<AppIconWidget> createState() => _AppIconWidgetState();
}

class _AppIconWidgetState extends State<AppIconWidget> {
  Uint8List? _icon;

  @override
  void initState() {
    super.initState();
    _loadIcon();
  }

  Future<void> _loadIcon() async {
    try {
      // Ba'zi qurilmalarda app.icon bo‘sh bo‘ladi, shuning uchun qayta yuklaymiz
      final apps = await InstalledApps.getInstalledApps(
        excludeSystemApps: true,
        excludeNonLaunchableApps: true,
      );
      final app = apps.firstWhere(
        (a) => a.packageName == widget.app.packageName,
        orElse: () => widget.app,
      );
      setState(() => _icon = app.icon);
    } catch (_) {
      setState(() => _icon = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _icon != null
        ? Image.memory(
            _icon!,
            width: widget.size,
            height: widget.size,
            fit: BoxFit.contain,
          )
        : Icon(Icons.android, size: widget.size, color: Colors.white54);
  }
}
