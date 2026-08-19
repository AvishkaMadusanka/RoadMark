import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

/// USON Upload Image Modal Design System Colors
class USONUploadColors {
  static const Color primaryBlue = Color(0xFF0B63D4);
  static const Color primaryBlueDark = Color(0xFF0A52B0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFFAFAFA);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  static const Color charcoal = Color(0xFF212121);
  static const Color black = Color(0xFF000000);
  static const Color blackDark = Color(0xFF1A1A1A);
  static const Color overlayColor = Color.fromARGB(102, 0, 0, 0);
}

/// USON Upload Image Modal Typography
class USONUploadTypography {
  static const TextStyle modalTitle = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w600,
    color: USONUploadColors.charcoal,
    height: 1.4,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: USONUploadColors.white,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: USONUploadColors.darkGray,
  );
}

/// USON Upload Image Modal Spacing Constants
class USONUploadSpacing {
  static const double modalWidth = 350.0;
  static const double modalPadding = 30.0;
  static const double titleMarginBottom = 28.0;
  static const double buttonHeight = 50.0;
  static const double buttonMarginBottom = 14.0;
  static const double buttonBorderRadius = 11.0;
  static const double modalBorderRadius = 18.0;
  static const double shadowBlur = 16.0;
  static const double shadowOffset = 4.0;
}

/// Upload Image Modal Result
class UploadImageResult {
  final File? imageFile;
  final String source; // 'camera' or 'gallery'

  UploadImageResult({
    this.imageFile,
    required this.source,
  });
}

/// USON Upload Image Modal Widget
class USONUploadImageModal extends StatefulWidget {
  final Function(UploadImageResult) onImageSelected;
  final VoidCallback onCancel;

  const USONUploadImageModal({
    super.key,
    required this.onImageSelected,
    required this.onCancel,
  });

  @override
  State<USONUploadImageModal> createState() => _USONUploadImageModalState();
}

class _USONUploadImageModalState extends State<USONUploadImageModal>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _captureImage() async {
    try {
      final XFile? image =
          await _imagePicker.pickImage(source: ImageSource.camera);
      if (image != null) {
        widget.onImageSelected(
          UploadImageResult(
            imageFile: File(image.path),
            source: 'camera',
          ),
        );
        if (mounted) {
          Navigator.pop(context);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error capturing image: $e')),
        );
      }
    }
  }

  Future<void> _chooseFromLibrary() async {
    try {
      final XFile? image =
          await _imagePicker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        widget.onImageSelected(
          UploadImageResult(
            imageFile: File(image.path),
            source: 'gallery',
          ),
        );
        if (mounted) {
          Navigator.pop(context);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error selecting image: $e')),
        );
      }
    }
  }

  void _handleCancel() {
    widget.onCancel();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final modalWidth =
        isMobile ? MediaQuery.of(context).size.width * 0.9 : USONUploadSpacing.modalWidth;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Stack(
        children: [
          /// Overlay Background
          GestureDetector(
            onTap: _handleCancel,
            child: Container(
              color: USONUploadColors.overlayColor,
            ),
          ),

          /// Modal Dialog
          Center(
            child: SlideTransition(
              position: _slideAnimation,
              child: Container(
                width: modalWidth,
                decoration: BoxDecoration(
                  color: USONUploadColors.white,
                  borderRadius:
                      BorderRadius.circular(USONUploadSpacing.modalBorderRadius),
                  boxShadow: [
                    BoxShadow(
                      color: USONUploadColors.charcoal.withValues(alpha: 38),
                      blurRadius: USONUploadSpacing.shadowBlur,
                      offset: Offset(0, USONUploadSpacing.shadowOffset),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(USONUploadSpacing.modalPadding),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// Modal Title
                      _buildModalTitle(),
                      SizedBox(height: USONUploadSpacing.titleMarginBottom),

                      /// Capture Image Button
                      _buildPrimaryButton(
                        label: 'Capture Image',
                        icon: Icons.camera_alt_outlined,
                        onPressed: _captureImage,
                      ),
                      SizedBox(height: USONUploadSpacing.buttonMarginBottom),

                      /// Choose from Library Button
                      _buildPrimaryButton(
                        label: 'Choose from Library',
                        icon: Icons.image_outlined,
                        onPressed: _chooseFromLibrary,
                      ),
                      SizedBox(height: USONUploadSpacing.buttonMarginBottom),

                      /// Cancel Button
                      _buildCancelButton(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModalTitle() {
    return Text(
      'Upload Image',
      textAlign: TextAlign.center,
      style: USONUploadTypography.modalTitle,
    );
  }

  Widget _buildPrimaryButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: USONUploadSpacing.buttonHeight,
      child: _buildButton(
        label: label,
        icon: icon,
        backgroundColor: USONUploadColors.primaryBlue,
        hoverColor: USONUploadColors.primaryBlueDark,
        textColor: USONUploadColors.white,
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildCancelButton() {
    return SizedBox(
      width: double.infinity,
      height: USONUploadSpacing.buttonHeight,
      child: _buildButton(
        label: 'Cancel',
        icon: Icons.close_outlined,
        backgroundColor: USONUploadColors.black,
        hoverColor: USONUploadColors.blackDark,
        textColor: USONUploadColors.white,
        onPressed: _handleCancel,
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required IconData icon,
    required Color backgroundColor,
    required Color hoverColor,
    required Color textColor,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(USONUploadSpacing.buttonBorderRadius),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(USONUploadSpacing.buttonBorderRadius),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    color: textColor,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: USONUploadTypography.buttonText.copyWith(
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Upload Image Modal Dialog Helper Function
Future<UploadImageResult?> showUSONUploadImageModal({
  required BuildContext context,
  required Function(UploadImageResult) onImageSelected,
}) async {
  return showDialog<UploadImageResult?>(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black45,
    builder: (BuildContext context) {
      return USONUploadImageModal(
        onImageSelected: (result) {
          onImageSelected(result);
        },
        onCancel: () {
          Navigator.pop(context);
        },
      );
    },
  );
}

/// Example Implementation Screen
class USONUploadImageExampleScreen extends StatefulWidget {
  const USONUploadImageExampleScreen({super.key});

  @override
  State<USONUploadImageExampleScreen> createState() =>
      _USONUploadImageExampleScreenState();
}

class _USONUploadImageExampleScreenState
    extends State<USONUploadImageExampleScreen> {
  File? _selectedImage;
  String _selectedSource = '';

  void _showUploadModal() {
    showUSONUploadImageModal(
      context: context,
      onImageSelected: (result) {
        setState(() {
          _selectedImage = result.imageFile;
          _selectedSource = result.source;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Image selected from ${result.source}',
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: USONUploadColors.lightGray,
      appBar: AppBar(
        title: const Text('Upload Image Modal'),
        backgroundColor: USONUploadColors.primaryBlue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_selectedImage != null)
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: USONUploadColors.mediumGray),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: (() {
                    if (kIsWeb) {
                      return Image.network(
                        _selectedImage!.path,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(Icons.image_outlined),
                          );
                        },
                      );
                    }

                    return Image.file(
                      _selectedImage!,
                      fit: BoxFit.cover,
                    );
                  })(),
                ),
              )
            else
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: USONUploadColors.mediumGray),
                  borderRadius: BorderRadius.circular(8),
                  color: USONUploadColors.white,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image_outlined,
                        size: 50,
                        color: USONUploadColors.darkGray,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No image selected',
                        style: USONUploadTypography.body,
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 24),
            if (_selectedImage != null && _selectedSource.isNotEmpty)
              Text(
                'Source: $_selectedSource',
                style: USONUploadTypography.body,
              ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _showUploadModal,
              icon: const Icon(Icons.upload_rounded),
              label: const Text('Select Image'),
              style: ElevatedButton.styleFrom(
                backgroundColor: USONUploadColors.primaryBlue,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Main App
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'USON Upload Image Modal',
      theme: ThemeData(
        primaryColor: USONUploadColors.primaryBlue,
        useMaterial3: true,
      ),
      home: const USONUploadImageExampleScreen(),
    );
  }
}