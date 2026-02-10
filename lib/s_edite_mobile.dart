import 'package:flutter/material.dart';

/// USON Edit Mobile Design System Colors
class USONEditMobileColors {
  static const Color primaryBlue = Color(0xFF0B63D4);
  static const Color primaryBlueDark = Color(0xFF0A52B0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color inputGray = Color(0xFFE8E8E8);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  static const Color charcoal = Color(0xFF212121);
  static const Color placeholderText = Color(0xFF999999);
  static const Color borderGray = Color(0xFFD0D0D0);
  static const Color errorRed = Color(0xFFE53935);
}

/// USON Edit Mobile Typography
class USONEditMobileTypography {
  static const TextStyle pageTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: USONEditMobileColors.charcoal,
  );

  static const TextStyle fieldLabel = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    color: USONEditMobileColors.charcoal,
  );

  static const TextStyle fieldPlaceholder = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    color: USONEditMobileColors.placeholderText,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: USONEditMobileColors.white,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: USONEditMobileColors.darkGray,
  );

  static const TextStyle errorText = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: USONEditMobileColors.errorRed,
  );
}

/// USON Edit Mobile Spacing Constants
class USONEditMobileSpacing {
  static const double headerHeight = 56.0;
  static const double headerPadding = 14.0;
  static const double backArrowSize = 26.0;
  static const double headerGap = 14.0;
  static const double contentMarginVertical = 70.0;
  static const double contentPaddingHorizontal = 20.0;
  static const double labelMarginTop = 60.0;
  static const double labelMarginBottom = 12.0;
  static const double inputHeight = 50.0;
  static const double inputBorderRadius = 9.0;
  static const double inputMarginBottom = 50.0;
  static const double buttonHeight = 50.0;
  static const double buttonBorderRadius = 9.0;
  static const double buttonMarginTop = 40.0;
  static const double iconSize = 19.0;
  static const double iconMargin = 14.0;
}

/// USON Edit Mobile Phone Input Widget
class USONEditMobilePhoneInput extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSubmit;
  final String? errorMessage;
  final bool isLoading;

  const USONEditMobilePhoneInput({
    super.key,
    required this.controller,
    required this.onSubmit,
    this.errorMessage,
    this.isLoading = false,
  });

  @override
  State<USONEditMobilePhoneInput> createState() =>
      _USONEditMobilePhoneInputState();
}

class _USONEditMobilePhoneInputState extends State<USONEditMobilePhoneInput> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label
        Text(
          'Mobile Phone',
          style: USONEditMobileTypography.fieldLabel,
        ),
        SizedBox(height: USONEditMobileSpacing.labelMarginBottom),

        /// Input Field
        Container(
          height: USONEditMobileSpacing.inputHeight,
          decoration: BoxDecoration(
            color: _isFocused
                ? Color(0xFFE0E0E0)
                : USONEditMobileColors.inputGray,
            borderRadius: BorderRadius.circular(
              USONEditMobileSpacing.inputBorderRadius,
            ),
            border: Border.all(
              color: widget.errorMessage != null
                  ? USONEditMobileColors.errorRed
                  : Colors.transparent,
              width: 1,
            ),
          ),
          child: TextField(
            focusNode: _focusNode,
            controller: widget.controller,
            keyboardType: TextInputType.phone,
            enabled: !widget.isLoading,
            decoration: InputDecoration(
              hintText: 'Enter your Mobile No',
              hintStyle: USONEditMobileTypography.fieldPlaceholder,
              border: InputBorder.none,
              prefixIcon: Padding(
                padding: EdgeInsets.only(
                  left: USONEditMobileSpacing.iconMargin,
                  right: 0,
                ),
                child: Icon(
                  Icons.phone_outlined,
                  color: USONEditMobileColors.darkGray,
                  size: USONEditMobileSpacing.iconSize,
                ),
              ),
              prefixIconConstraints: const BoxConstraints(
                minWidth: 40,
                minHeight: 50,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14.0,
                vertical: 12.0,
              ),
            ),
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w400,
              color: USONEditMobileColors.charcoal,
            ),
          ),
        ),

        /// Error Message
        if (widget.errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              widget.errorMessage!,
              style: USONEditMobileTypography.errorText,
            ),
          ),
      ],
    );
  }
}

/// USON Edit Mobile Primary Button
class USONEditMobileButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool enabled;

  const USONEditMobileButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
  });

  @override
  State<USONEditMobileButton> createState() => _USONEditMobileButtonState();
}

class _USONEditMobileButtonState extends State<USONEditMobileButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.enabled && !widget.isLoading ? widget.onPressed : null,
        child: Container(
          height: USONEditMobileSpacing.buttonHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: widget.enabled
                ? (_isHovered
                    ? USONEditMobileColors.primaryBlueDark
                    : USONEditMobileColors.primaryBlue)
                : USONEditMobileColors.mediumGray,
            borderRadius: BorderRadius.circular(
              USONEditMobileSpacing.buttonBorderRadius,
            ),
            boxShadow: _isHovered && widget.enabled
                ? [
                    BoxShadow(
                      color: USONEditMobileColors.primaryBlue.withValues(alpha: 64),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: widget.isLoading
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        widget.enabled
                            ? USONEditMobileColors.white
                            : USONEditMobileColors.darkGray,
                      ),
                    ),
                  )
                : Text(
                    widget.label,
                    style: USONEditMobileTypography.buttonText,
                  ),
          ),
        ),
      ),
    );
  }
}

/// USON Edit Mobile Screen
class USONEditMobileScreen extends StatefulWidget {
  final VoidCallback? onBackPressed;

  const USONEditMobileScreen({
    super.key,
    this.onBackPressed,
  });

  @override
  State<USONEditMobileScreen> createState() => _USONEditMobileScreenState();
}

class _USONEditMobileScreenState extends State<USONEditMobileScreen> {
  late TextEditingController _phoneController;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  bool _isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^[\d\s\-\+\(\)]{10,}$');
    return phoneRegex.hasMatch(phone);
  }

  void _handleSubmit() {
    setState(() {
      if (_phoneController.text.isEmpty) {
        _errorMessage = 'Please enter a phone number';
      } else if (!_isValidPhone(_phoneController.text)) {
        _errorMessage = 'Please enter a valid phone number';
      } else {
        _errorMessage = null;
        _sendOTP();
      }
    });
  }

  Future<void> _sendOTP() async {
    setState(() => _isLoading = true);
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'OTP sent to ${_phoneController.text}',
            ),
          ),
        );

        // Navigate to OTP verification screen
        // Navigator.push(...);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to send OTP. Please try again.';
        });
      }
    }
  }

  void _handleBackPressed() {
    widget.onBackPressed?.call();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: USONEditMobileColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: USONEditMobileColors.white,
        leading: GestureDetector(
          onTap: _handleBackPressed,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Icon(
              Icons.arrow_back,
              color: USONEditMobileColors.charcoal,
              size: USONEditMobileSpacing.backArrowSize,
            ),
          ),
        ),
        title: Text(
          'Edit mobile',
          style: USONEditMobileTypography.pageTitle,
        ),
        centerTitle: false,
        titleSpacing: 12,
      ),
      body: SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height -
                AppBar().preferredSize.height -
                MediaQuery.of(context).padding.top,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: USONEditMobileSpacing.contentPaddingHorizontal,
              vertical: USONEditMobileSpacing.contentMarginVertical,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Phone Input Field
                USONEditMobilePhoneInput(
                  controller: _phoneController,
                  onSubmit: _handleSubmit,
                  errorMessage: _errorMessage,
                  isLoading: _isLoading,
                ),
                SizedBox(height: USONEditMobileSpacing.inputMarginBottom),

                /// Send OTP Button
                USONEditMobileButton(
                  label: 'Send OTP',
                  isLoading: _isLoading,
                  enabled: !_isLoading,
                  onPressed: _handleSubmit,
                ),

                /// Additional spacing at bottom
                SizedBox(
                  height: MediaQuery.of(context).padding.bottom + 20,
                ),
              ],
            ),
          ),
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
      title: 'USON Edit Mobile',
      theme: ThemeData(
        primaryColor: USONEditMobileColors.primaryBlue,
        useMaterial3: true,
        scaffoldBackgroundColor: USONEditMobileColors.white,
      ),
      home: const USONEditMobileScreen(),
    );
  }
}