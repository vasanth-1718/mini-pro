import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:minipro/datastorer/userdata.dart';
import 'package:minipro/pages/mainflow/addAtt.dart';
import 'package:minipro/pages/mainflow/attPage.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';

class Homepage extends StatefulWidget {
  final data;

  const Homepage({super.key, required this.data});
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final MobileScannerController controller = MobileScannerController(
    facing: CameraFacing.back,
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  void _showResult(String raw) {
    Map<String, dynamic>? json;
    try {
      json = jsonDecode(raw);
    } catch (_) {}
    if (json != null) {
      final addatt = Addatt.fromJson(json); // convert
      AddAttStore.push(addatt); // store
      debugPrint('AddAtt saved: $addatt');
      Navigator.of(context).pushReplacementNamed('/attPage');
    }

    // showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   builder: (_) => DraggableScrollableSheet(
    //     expand: false,
    //     builder: (_, scrollController) => Padding(
    //       padding: const EdgeInsets.all(16),
    //       child: ListView(
    //         controller: scrollController,
    //         children: [
    //           Row(
    //             children: [
    //               const Icon(Icons.qr_code, size: 24),
    //               const SizedBox(width: 8),
    //               Text('Scanned Data',
    //                   style: Theme.of(context).textTheme.titleMedium),
    //               const Spacer(),
    //               IconButton(
    //                 icon: const Icon(Icons.close),
    //                 onPressed: () => Navigator.pop(context),
    //               ),
    //             ],
    //           ),
    //           const Divider(),
    //           Text('Raw string:',
    //               style: Theme.of(context).textTheme.labelMedium),
    //           SelectableText(raw),
    //           const SizedBox(height: 12),
    //           if (json != null) ...[
    //             Text('Parsed JSON:',
    //                 style: Theme.of(context).textTheme.labelMedium),
    //             SelectableText(
    //                 const JsonEncoder.withIndent('  ').convert(json)),
    //           ],
    //           const SizedBox(height: 24),
    //           ElevatedButton.icon(
    //             icon: const Icon(Icons.copy),
    //             label: const Text('Copy to clipboard'),
    //             onPressed: () {
    //               Clipboard.setData(ClipboardData(text: raw));
    //               ScaffoldMessenger.of(context).showSnackBar(
    //                 const SnackBar(content: Text('Copied!')),
    //               );
    //             },
    //           )
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }

  Map get payload => Userdata.userCreds;
  @override
  Widget build(BuildContext context) {
    final jsonString = jsonEncode(payload);
    return Userdata.userCreds['role'] != "Student"
        ? Scaffold(
            appBar: AppBar(
              title: const Text('Scan a QR code'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.flash_on),
                  onPressed: controller.toggleTorch,
                ),
                IconButton(
                  icon: const Icon(Icons.cameraswitch),
                  onPressed: controller.switchCamera,
                ),
              ],
            ),
            body: MobileScanner(
              controller: controller,
              onDetect: (capture) {
                final raw = capture.barcodes.first.rawValue;
                if (raw != null) _showResult(raw);
              },
            ),
          )
        : Scaffold(
            body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CircleAvatar(
                      backgroundColor: Colors.grey[200],
                      radius: MediaQuery.sizeOf(context).width / 6,
                      foregroundImage: NetworkImage(
                        "https://api.dicebear.com/9.x/lorelei/png?seed=Andrea&backgroundType=gradientLinear&earrings[]&mouth=happy01,happy02,happy03,happy04,happy05,happy06,happy07,happy08,happy09,happy10,happy11,happy12,happy13,happy14,happy15,happy16,happy17,happy18",
                      ),
                      child: Icon(Icons.person,
                          size: 30, color: Colors.grey), // fallback icon
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                    width: MediaQuery.sizeOf(context).width,
                    padding: EdgeInsets.symmetric(horizontal: 17, vertical: 15),
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Mobile Number : ${Userdata.userCreds['username']}",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Container(
                    width: MediaQuery.sizeOf(context).width,
                    padding: EdgeInsets.symmetric(horizontal: 17, vertical: 15),
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Name : ${Userdata.userCreds['name']}",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Container(
                    width: MediaQuery.sizeOf(context).width,
                    padding: EdgeInsets.symmetric(horizontal: 17, vertical: 15),
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "UID : ${Userdata.userCreds['UID']}",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Container(
                    width: MediaQuery.sizeOf(context).width,
                    padding: EdgeInsets.symmetric(horizontal: 17, vertical: 15),
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Total Attendance : ${Userdata.userCreds['attendedClasses']}",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 3️⃣  Render the QR code.
                        QrImageView(
                          data: jsonString, // the encoded payload
                          version: QrVersions.auto,
                          size: 220,
                          gapless: false,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Center(
                    child: Text(
                      "Scan the QR Mark Attendance",
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),
          ));
  }
}
