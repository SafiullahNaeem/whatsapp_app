// SCREEN 12 — QR Code Scanner
// Location: lib/screens/main/qr_scanner_screen.dart

import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});
  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _scanLine;
  bool _torchOn = false;
  bool _scanned = false;

  @override
  void initState() {
    super.initState();
    _scanLine = AnimationController(
        vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _scanLine.dispose();
    super.dispose();
  }

  void _simulateScan() {
    setState(() => _scanned = true);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Contact Found'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            CircleAvatar(
                radius: 36,
                backgroundColor: AppColors.teal,
                child: Text('A', style: TextStyle(color: Colors.white, fontSize: 28))),
            SizedBox(height: 12),
            Text('Ahmed Ali',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('+92 300 1234567', style: TextStyle(color: AppColors.grey)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () { Navigator.pop(context); setState(() => _scanned = false); },
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('ADD CONTACT', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Scan QR Code'),
        actions: [
          IconButton(
            icon: Icon(_torchOn ? Icons.flashlight_on : Icons.flashlight_off,
                color: Colors.white),
            tooltip: 'Toggle torch',
            onPressed: () => setState(() => _torchOn = !_torchOn),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Point your camera at a WhatsApp QR code to add a contact.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
          const SizedBox(height: 32),

          // Camera viewfinder
          Center(
            child: SizedBox(
              width: 280,
              height: 280,
              child: Stack(
                children: [
                  // Dark overlay with cutout feel
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white24, width: 1),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey[900],
                    ),
                    child: const Center(
                      child: Icon(Icons.qr_code, color: Colors.white10, size: 140),
                    ),
                  ),

                  // Animated scan line
                  AnimatedBuilder(
                    animation: _scanLine,
                    builder: (_, __) => Positioned(
                      top: _scanLine.value * 260,
                      left: 10,
                      right: 10,
                      child: Container(
                        height: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            Colors.transparent,
                            AppColors.accent,
                            Colors.transparent,
                          ]),
                        ),
                      ),
                    ),
                  ),

                  // Corner markers
                  ..._corners(),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _ActionBtn(
                icon: Icons.image_outlined,
                label: 'Scan from\ngallery',
                onTap: _simulateScan,
              ),
              const SizedBox(width: 40),
              _ActionBtn(
                icon: Icons.my_location,
                label: 'Scan my\nQR code',
                onTap: () => _showMyQr(context),
              ),
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  List<Widget> _corners() {
    const size = 24.0;
    const thick = 4.0;
    const color = AppColors.accent;
    return [
      Positioned(top: 0, left: 0, child: _Corner(size: size, thick: thick, color: color, top: true, left: true)),
      Positioned(top: 0, right: 0, child: _Corner(size: size, thick: thick, color: color, top: true, left: false)),
      Positioned(bottom: 0, left: 0, child: _Corner(size: size, thick: thick, color: color, top: false, left: true)),
      Positioned(bottom: 0, right: 0, child: _Corner(size: size, thick: thick, color: color, top: false, left: false)),
    ];
  }

  void _showMyQr(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('My QR Code',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            Container(
              width: 200, height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primary, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(child: Icon(Icons.qr_code_2, size: 160, color: AppColors.primary)),
            ),
            const SizedBox(height: 16),
            const Text('+92 300 0000000',
                style: TextStyle(color: AppColors.grey, fontSize: 14)),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.share),
              label: const Text('Share QR Code'),
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _Corner extends StatelessWidget {
  final double size;
  final double thick;
  final Color color;
  final bool top;
  final bool left;
  const _Corner({required this.size, required this.thick, required this.color, required this.top, required this.left});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        border: Border(
          top: top ? BorderSide(color: color, width: thick) : BorderSide.none,
          bottom: !top ? BorderSide(color: color, width: thick) : BorderSide.none,
          left: left ? BorderSide(color: color, width: thick) : BorderSide.none,
          right: !left ? BorderSide(color: color, width: thick) : BorderSide.none,
        ),
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionBtn({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white12,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white24),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}