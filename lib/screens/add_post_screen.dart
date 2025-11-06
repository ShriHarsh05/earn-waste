import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final MobileScannerController _scannerController = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
  );
  final TextEditingController _serialCodeController = TextEditingController();

  bool _isScannerRunning = true;
  bool _isRestarting = false;
  
  // --- NEW: A Future to track initial camera setup ---
  Future<void>? _cameraInitializationFuture;

  @override
  void initState() {
    super.initState();
    // Start the camera initialization process here
    _cameraInitializationFuture = _initializeCamera();
  }

  // --- NEW METHOD: Handles initial camera setup ---
  Future<void> _initializeCamera() async {
    // We explicitly call start() here and await it.
    // The MobileScanner widget itself will use this already started controller.
    try {
      await _scannerController.start();
      if (mounted) {
        setState(() {
          _isScannerRunning = true; // Confirm scanner is now running
        });
      }
    } catch (e) {
      // Handle initial start error if any, potentially show error message
      debugPrint("Initial camera start failed: $e");
      if (mounted) {
        setState(() {
          _isScannerRunning = false; // Indicate camera failed to start initially
        });
      }
    }
  }

  @override
  void dispose() {
    _scannerController.dispose();
    _serialCodeController.dispose();
    super.dispose();
  }

  void _handleBarcode(BarcodeCapture capture) async {
    if (capture.barcodes.isNotEmpty) {
      final String? code = capture.barcodes.first.rawValue;
      if (code != null) {
        if (mounted) {
          // It's crucial to stop before updating UI
          await _scannerController.stop(); 
          setState(() {
            _serialCodeController.text = code;
            _isScannerRunning = false; // Scanner no longer running, show checkmark
          });
        }
      }
    }
  }

  void _restartScanner() async {
    if (mounted && !_isRestarting) {
      setState(() {
        _isRestarting = true;
        _serialCodeController.clear();
      });

      // Ensure it's stopped before trying to start again
      await _scannerController.stop(); 

      // Now, try to start it again
      try {
        await _scannerController.start();
        if (mounted) {
          setState(() {
            _isScannerRunning = true; // Scanner is now running
            _isRestarting = false;
          });
        }
      } catch (e) {
        debugPrint("Restart camera failed: $e");
        if (mounted) {
          setState(() {
            _isScannerRunning = false; // Restart failed
            _isRestarting = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('List an Item'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Scan Product Code',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Scan the QR code or barcode (serial code) on your item.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                // --- Using FutureBuilder for initial camera setup ---
                child: FutureBuilder<void>(
                  future: _cameraInitializationFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done) {
                      if (snapshot.hasError || !_isScannerRunning) {
                        // Show error or checkmark if scanner is not running
                        return Center(
                          child: snapshot.hasError
                              ? Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Failed to start camera: ${snapshot.error?.toString() ?? 'Unknown error'}',
                                    style: const TextStyle(color: Colors.white),
                                    textAlign: TextAlign.center,
                                  ),
                                )
                              : Icon(
                                  Icons.check_circle,
                                  color: theme.colorScheme.primary,
                                  size: 80,
                                ),
                        );
                      } else {
                        // Camera is initialized and running
                        return MobileScanner(
                          controller: _scannerController,
                          onDetect: _handleBarcode,
                          errorBuilder: (context, error, child) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'Failed to start camera: ${error.errorDetails?.message ?? 'Unknown error'}',
                                  style: const TextStyle(color: Colors.white),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            );
                          },
                        );
                      }
                    } else {
                      // Show loading indicator while camera initializes
                      return Center(
                        child: CircularProgressIndicator(
                          color: theme.colorScheme.primary,
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildTextField(
              controller: _serialCodeController,
              label: 'Product Serial Code',
              readOnly: true,
              suffixIcon: Icons.clear,
              onSuffixIconPressed: () => _serialCodeController.clear(),
            ),
            const SizedBox(height: 16),
            _buildTextField(label: 'Item Title'),
            const SizedBox(height: 16),
            _buildTextField(
              label: 'Price',
              prefixIcon: Icons.currency_rupee,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            if (!_isScannerRunning)
              ElevatedButton.icon(
                onPressed: _isRestarting ? null : _restartScanner,
                icon: const Icon(Icons.camera_alt),
                label: Text(_isRestarting ? 'Starting...' : 'Scan Again'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: theme.colorScheme.surface,
                  foregroundColor: theme.colorScheme.onSurface,
                ),
              ),
            const SizedBox(height: 8),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: isDarkMode ? Colors.black : Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Post Item'),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for styled text fields
  Widget _buildTextField({
    TextEditingController? controller,
    required String label,
    IconData? prefixIcon,
    IconData? suffixIcon,
    VoidCallback? onSuffixIconPressed,
    bool readOnly = false,
    TextInputType? keyboardType,
  }) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final fillColor = isDarkMode ? Colors.grey[850] : Colors.grey[100];
    final iconColor = Colors.grey[500];
    final labelColor = Colors.grey[500];
    final borderColor = isDarkMode ? Colors.grey[800]! : Colors.grey[300]!;

    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      keyboardType: keyboardType,
      style: TextStyle(color: theme.colorScheme.onSurface),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: labelColor),
        filled: true,
        fillColor: fillColor,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: iconColor) : null,
        suffixIcon: suffixIcon != null
            ? IconButton(
                icon: Icon(suffixIcon, color: iconColor),
                onPressed: onSuffixIconPressed,
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: theme.colorScheme.primary,
            width: 2,
          ),
        ),
      ),
    );
  }
}