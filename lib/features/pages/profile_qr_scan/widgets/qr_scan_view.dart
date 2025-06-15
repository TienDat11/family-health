import 'dart:io';
import 'dart:math';

import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter/material.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

class QrScanView extends StatefulWidget {
  final Function(QRViewController?, String) onQRListener;
  const QrScanView({
    super.key,
    required this.onQRListener,
  });

  @override
  State<QrScanView> createState() => _QrScanViewState();
}

class _QrScanViewState extends State<QrScanView> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? _controller;
  Throttle? throttle;

  @override
  void initState() {
    super.initState();
    throttle = Throttle<String>(
      const Duration(milliseconds: 300),
      onChanged: (s) => widget.onQRListener.call(_controller, s),
      initialValue: '',
    );
  }

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      _controller!.pauseCamera();
    } else if (Platform.isIOS) {
      _controller!.resumeCamera();
    }
  }

  @override
  Widget build(BuildContext context) {
    // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
    var scanArea = min(MediaQuery.of(context).size.width,
            MediaQuery.of(context).size.height) *
        0.8;

    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
        borderColor: Colors.red,
        borderRadius: 10,
        borderLength: 30,
        borderWidth: 10,
        cutOutSize: scanArea,
      ),
      onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
    );
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    LogUtils.d('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('no Permission')),
      );
    }
  }

  void _onQRViewCreated(QRViewController controller) {
    _controller = controller;
    controller.scannedDataStream.listen((scanData) {
      if (!scanData.code.isNullOrEmpty) {
        LogUtils.d("scanData.code:: ${scanData.code}");
        // Remove surrounding double quotes
        final urlStr = scanData.code!.replaceAll('"', '');
        // Parse into Uri
        final uri = Uri.parse(urlStr);
        // Get code
        final lastSegment = uri.pathSegments.last;
        throttle?.value = lastSegment;
      }
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
