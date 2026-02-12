import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:my_first/result.dart';

class QRScannerScreen extends StatefulWidget {
  @override
  _QRScannerScreenState createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> with SingleTickerProviderStateMixin {
  MobileScannerController cameraController = MobileScannerController();
  late AnimationController _animationController;
  late Animation<double> _animation;
  bool isFlash0n = false;
  bool hasScanned=false;


  @override
  void initState() {
    super.initState();

    // Animation Controller for blue line movement
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2), // Duration of one cycle
    )..repeat(reverse: true); // Repeat animation up and down

    _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
      Text("QR Scanner",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
        actions: [
        IconButton(onPressed: (){
          setState(() {
            isFlash0n = !isFlash0n;
           cameraController.toggleTorch();
          });
        }, icon: Icon(isFlash0n ? Icons.flash_on : Icons.flash_off, color: Colors.white),),
          IconButton(
            onPressed: () {
              cameraController.switchCamera();
            },
            icon: Icon(Icons.cameraswitch, color: Colors.white),
          ),
      ],),
      body: Stack(
        children: [
          // Camera Scanner
          MobileScanner(
            // controller: cameraController,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
            if (barcodes.isNotEmpty && !hasScanned){
              String rawValue =barcodes.first.rawValue ?? 'No Data';
              Navigator.push(context, MaterialPageRoute(builder:(context) => result(scannedData :rawValue,),));
            }
            },
          ),

          // Custom Overlay with animated scanning line
          QRScannerOverlay(animation: _animation),
        ],
      ),
    );
  }
}

// Custom overlay widget with animated scanning line
class QRScannerOverlay extends StatelessWidget {
  final Animation<double> animation;

  const QRScannerOverlay({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Center(
        child: Stack(
          children: [

            // Scanner border box
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 4),
                borderRadius: BorderRadius.circular(16),
                color: Colors.transparent,
              ),
            ),

            // Animated scanning line (horizontal line moving up and down)
            AnimatedBuilder(
              animation: animation,
              builder: (context, child) {
                return Positioned(
                  top:240 * animation.value, // Animated position for the line
                  left: 1,
                  right: 1,
                  child: Container(
                    height: 3, // Scanning line thickness
                    color: Colors.blue, // Scanning line color
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}