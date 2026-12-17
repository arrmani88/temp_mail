import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mail/data/mailbox.dart';
import 'package:mail/widgets/common_widgets.dart';

/// "Expires in 23:41:08", counting down to [addressExpiresAt]. When it reaches
/// zero the address is replaced with a new one and the visitor is told.
class ExpiryCountdown extends StatefulWidget {
  const ExpiryCountdown({Key? key}) : super(key: key);

  @override
  State<ExpiryCountdown> createState() => _ExpiryCountdownState();
}

class _ExpiryCountdownState extends State<ExpiryCountdown> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    // The Home tab is rebuilt when the visitor comes back to it, so an address
    // that expired meanwhile is replaced right away.
    WidgetsBinding.instance.addPostFrameCallback((_) => _tick());
  }

  void _tick() {
    if (!mounted) return;
    if (!DateTime.now().isBefore(addressExpiresAt.value)) {
      changeAddress();
      showInfo(context, 'address_expired'.tr(), icon: Icons.autorenew);
    }
    setState(() {});
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  static String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.onSurfaceVariant;
    return ValueListenableBuilder<DateTime>(
      valueListenable: addressExpiresAt,
      builder: (context, expires, _) {
        Duration left = expires.difference(DateTime.now());
        if (left.isNegative) left = Duration.zero;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.timer_outlined, size: 16.0, color: color),
            const SizedBox(width: 6.0),
            Text(
              'expires_in'.tr(namedArgs: {'time': _format(left)}),
              style: TextStyle(fontSize: 13.0, color: color, fontFeatures: const [FontFeature.tabularFigures()]),
            ),
          ],
        );
      },
    );
  }
}
