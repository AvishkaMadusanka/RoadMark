import 'package:flutter/material.dart';

/// USON Security Design System Colors
class USONSecurityColors {
  static const Color primaryBlue = Color(0xFF0B63D4);
  static const Color primaryBlueDark = Color(0xFF0A52B0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color inputGray = Color(0xFFE8E8E8);
  static const Color cardGray = Color(0xFFF0F0F0);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  static const Color charcoal = Color(0xFF212121);
  static const Color placeholderText = Color(0xFF999999);
  static const Color tabBorder = Color(0xFFD0D0D0);
}

/// USON Security Typography
class USONSecurityTypography {
  static const TextStyle pageTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: USONSecurityColors.charcoal,
  );

  static const TextStyle instructionText = TextStyle(
    fontSize: 15.5,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: USONSecurityColors.charcoal,
  );

  static const TextStyle tabLabel = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: USONSecurityColors.charcoal,
  );

  static const TextStyle tabLabelActive = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: USONSecurityColors.primaryBlue,
  );

  static const TextStyle methodLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: USONSecurityColors.charcoal,
  );

  static const TextStyle methodSubtext = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    color: USONSecurityColors.placeholderText,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: USONSecurityColors.white,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: USONSecurityColors.darkGray,
  );
}

/// USON Security Spacing Constants
class USONSecuritySpacing {
  static const double headerHeight = 56.0;
  static const double headerPadding = 14.0;
  static const double backArrowSize = 26.0;
  static const double headerGap = 14.0;
  static const double instructionPaddingHorizontal = 20.0;
  static const double instructionPaddingVertical = 24.0;
  static const double tabHeight = 48.0;
  static const double tabPaddingHorizontal = 20.0;
  static const double contentPaddingHorizontal = 20.0;
  static const double contentPaddingVertical = 24.0;
  static const double cardPadding = 18.0;
  static const double cardMarginBottom = 18.0;
  static const double cardIconGap = 14.0;
  static const double cardIconSize = 24.0;
  static const double buttonHeight = 50.0;
  static const double buttonMarginTop = 40.0;
  static const double buttonBorderRadius = 9.0;
}

/// Reset Method Model
class ResetMethod {
  final String id;
  final String label;
  final IconData icon;
  final String methodTitle;
  final String methodSubtitle;

  ResetMethod({
    required this.id,
    required this.label,
    required this.icon,
    required this.methodTitle,
    required this.methodSubtitle,
  });
}

/// USON Security Content Card Widget
class USONSecurityContentCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const USONSecurityContentCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(USONSecuritySpacing.cardPadding),
      margin: EdgeInsets.only(
        bottom: USONSecuritySpacing.cardMarginBottom,
      ),
      decoration: BoxDecoration(
        color: USONSecurityColors.cardGray,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Icon
          Container(
            padding: const EdgeInsets.all(4),
            child: Icon(
              icon,
              size: USONSecuritySpacing.cardIconSize,
              color: USONSecurityColors.charcoal,
            ),
          ),
          SizedBox(width: USONSecuritySpacing.cardIconGap),

          /// Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Title
                Text(
                  title,
                  style: USONSecurityTypography.methodLabel,
                ),
                const SizedBox(height: 3),

                /// Subtitle
                Text(
                  subtitle,
                  style: USONSecurityTypography.methodSubtext,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// USON Security Primary Button
class USONSecurityButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool enabled;

  const USONSecurityButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.enabled = true,
  });

  @override
  State<USONSecurityButton> createState() => _USONSecurityButtonState();
}

class _USONSecurityButtonState extends State<USONSecurityButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.enabled ? widget.onPressed : null,
        child: Container(
          height: USONSecuritySpacing.buttonHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: widget.enabled
                ? (_isHovered
                    ? USONSecurityColors.primaryBlueDark
                    : USONSecurityColors.primaryBlue)
                : USONSecurityColors.mediumGray,
            borderRadius: BorderRadius.circular(
              USONSecuritySpacing.buttonBorderRadius,
            ),
            boxShadow: _isHovered && widget.enabled
                ? [
                    BoxShadow(
                      color: USONSecurityColors.primaryBlue.withValues(alpha: 64),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              widget.label,
              style: USONSecurityTypography.buttonText,
            ),
          ),
        ),
      ),
    );
  }
}

/// USON Security Screen
class USONSecurityScreen extends StatefulWidget {
  final VoidCallback? onBackPressed;

  const USONSecurityScreen({
    super.key,
    this.onBackPressed,
  });

  @override
  State<USONSecurityScreen> createState() => _USONSecurityScreenState();
}

class _USONSecurityScreenState extends State<USONSecurityScreen> {
  late List<ResetMethod> _methods;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeMethods();
  }

  void _initializeMethods() {
    _methods = [
      ResetMethod(
        id: 'mobile',
        label: 'Mobile',
        icon: Icons.phone_outlined,
        methodTitle: 'via SMS',
        methodSubtitle: 'Enter Mobile Number',
      ),
      ResetMethod(
        id: 'email',
        label: 'Email',
        icon: Icons.mail_outline_rounded,
        methodTitle: 'via Email',
        methodSubtitle: 'Enter Email Address',
      ),
    ];
  }

  void _handleBackPressed() {
    widget.onBackPressed?.call();
    Navigator.pop(context);
  }

  void _handleContinue() {
    final selectedMethod = _methods[_selectedTabIndex];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Proceeding with ${selectedMethod.label} verification',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: USONSecurityColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: USONSecurityColors.white,
        leading: GestureDetector(
          onTap: _handleBackPressed,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Icon(
              Icons.arrow_back,
              color: USONSecurityColors.charcoal,
              size: USONSecuritySpacing.backArrowSize,
            ),
          ),
        ),
        title: Text(
          'Security',
          style: USONSecurityTypography.pageTitle,
        ),
        centerTitle: false,
        titleSpacing: 12,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Instruction Text
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: USONSecuritySpacing.instructionPaddingHorizontal,
                vertical: USONSecuritySpacing.instructionPaddingVertical,
              ),
              child: Text(
                'Select which contact details should we use to reset your password',
                style: USONSecurityTypography.instructionText,
              ),
            ),

            /// Tab Navigation
            Container(
              height: USONSecuritySpacing.tabHeight,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: USONSecurityColors.mediumGray,
                    width: 1,
                  ),
                ),
                color: USONSecurityColors.white,
              ),
              child: Row(
                children: List.generate(
                  _methods.length,
                  (index) {
                    final method = _methods[index];
                    final isActive = _selectedTabIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedTabIndex = index);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: USONSecuritySpacing.tabPaddingHorizontal,
                        ),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: isActive
                                  ? USONSecurityColors.primaryBlue
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            method.label,
                            style: isActive
                                ? USONSecurityTypography.tabLabelActive
                                : USONSecurityTypography.tabLabel,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            /// Tab Content
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: USONSecuritySpacing.contentPaddingHorizontal,
                vertical: USONSecuritySpacing.contentPaddingVertical,
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _buildTabContent(_selectedTabIndex),
              ),
            ),

            /// Continue Button
            Padding(
              padding: EdgeInsets.only(
                left: USONSecuritySpacing.contentPaddingHorizontal,
                right: USONSecuritySpacing.contentPaddingHorizontal,
                top: USONSecuritySpacing.buttonMarginTop,
                bottom: 40,
              ),
              child: USONSecurityButton(
                label: 'Continue',
                onPressed: _handleContinue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(int tabIndex) {
    final method = _methods[tabIndex];

    return Container(
      key: ValueKey<int>(tabIndex),
      child: USONSecurityContentCard(
        icon: method.icon,
        title: method.methodTitle,
        subtitle: method.methodSubtitle,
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
      title: 'USON Security',
      theme: ThemeData(
        primaryColor: USONSecurityColors.primaryBlue,
        useMaterial3: true,
        scaffoldBackgroundColor: USONSecurityColors.white,
      ),
      home: const USONSecurityScreen(),
    );
  }
}