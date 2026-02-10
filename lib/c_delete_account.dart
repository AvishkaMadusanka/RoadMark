import 'package:flutter/material.dart';

/// USON Design System - Flutter Implementation
/// A comprehensive design system for mobile-first applications

// ============================================================================
// COLOR PALETTE
// ============================================================================

class USONColors {
  // Primary Colors
  static const Color primary = Color(0xFFFF0000);
  static const Color primaryDark = Color(0xFFCC0000);
  
  // Neutral Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textMuted = Color(0xFF999999);
  
  // Borders
  static const Color border = Color(0xFFE0E0E0);
  
  // Semantic Colors
  static const Color infoBackground = Color(0xFFF5F5F5);
  static const Color infoIcon = Color(0xFF999999);
}

// ============================================================================
// TYPOGRAPHY
// ============================================================================

class USONTextStyles {
  static const String fontFamily = 'System';
  
  static const TextStyle pageTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: USONColors.textPrimary,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: USONColors.textPrimary,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: USONColors.textPrimary,
  );
  
  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: USONColors.textPrimary,
  );
  
  static const TextStyle button = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: Colors.white,
  );
  
  static const TextStyle instructionText = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: USONColors.textSecondary,
  );
}

// ============================================================================
// SPACING
// ============================================================================

class USONSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  
  // Component-specific spacing
  static const EdgeInsets cardPadding = EdgeInsets.all(22);
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(
    vertical: 16,
    horizontal: 24,
  );
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 16,
  );
}

// ============================================================================
// BORDER RADIUS
// ============================================================================

class USONBorderRadius {
  static const double sm = 8.0;
  static const double md = 10.0;
  static const double lg = 12.0;
  static const double circle = 999.0;
}

// ============================================================================
// WIDGETS
// ============================================================================

/// Primary Button Component
class USONPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDestructive;
  
  const USONPrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDestructive = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isDestructive ? USONColors.primary : USONColors.textPrimary,
          foregroundColor: Colors.white,
          padding: USONSpacing.buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(USONBorderRadius.md),
          ),
          elevation: 0,
          disabledBackgroundColor: USONColors.textMuted,
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(text, style: USONTextStyles.button),
      ),
    );
  }
}

/// Secondary Button Component
class USONSecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  
  const USONSecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: USONSpacing.buttonPadding,
          side: const BorderSide(color: USONColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(USONBorderRadius.md),
          ),
        ),
        child: Text(
          text,
          style: USONTextStyles.button.copyWith(color: USONColors.textPrimary),
        ),
      ),
    );
  }
}

/// Info Card Component
class USONInfoCard extends StatelessWidget {
  final Widget child;
  final bool showIcon;
  
  const USONInfoCard({
    super.key,
    required this.child,
    this.showIcon = true,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: USONColors.cardBackground,
        border: Border.all(color: USONColors.border),
        borderRadius: BorderRadius.circular(USONBorderRadius.md),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 13),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: USONSpacing.cardPadding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showIcon) ...[
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: USONColors.infoBackground,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.info_outline,
                size: 16,
                color: USONColors.infoIcon,
              ),
            ),
            const SizedBox(width: USONSpacing.md),
          ],
          Expanded(child: child),
        ],
      ),
    );
  }
}

/// Numbered Step Component
class USONNumberedStep extends StatelessWidget {
  final int number;
  final String title;
  final String description;
  
  const USONNumberedStep({
    super.key,
    required this.number,
    required this.title,
    required this.description,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$number. $title', style: USONTextStyles.label),
        const SizedBox(height: 6),
        Text(description, style: USONTextStyles.instructionText),
      ],
    );
  }
}

/// App Bar Component
class USONAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  
  const USONAppBar({
    super.key,
    required this.title,
    this.onBackPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: USONColors.background,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: USONColors.textPrimary),
        onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
      ),
      title: Text(title, style: USONTextStyles.pageTitle),
      titleSpacing: 0,
    );
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(56);
}

// ============================================================================
// EXAMPLE SCREEN IMPLEMENTATION
// ============================================================================

class DestructiveActionScreen extends StatefulWidget {
  const DestructiveActionScreen({super.key});
  
  @override
  State<DestructiveActionScreen> createState() => _DestructiveActionScreenState();
}

class _DestructiveActionScreenState extends State<DestructiveActionScreen> {
  bool _isLoading = false;
  
  void _handleAction() {
    setState(() => _isLoading = true);
    // Simulate action
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isLoading = false);
        // Handle completion
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: USONColors.background,
      appBar: const USONAppBar(title: 'Delete Account'),
      body: SafeArea(
        child: Padding(
          padding: USONSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: USONSpacing.lg),
                      
                      // Info Card with Steps
                      USONInfoCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Before delete your account, please follow these steps:',
                              style: USONTextStyles.bodyLarge,
                            ),
                            const SizedBox(height: USONSpacing.lg),
                            
                            const USONNumberedStep(
                              number: 1,
                              title: 'Clear Pending Payments:',
                              description: 'Ensure that all outstanding payments are settled to avoid any disruptions.',
                            ),
                            const SizedBox(height: USONSpacing.lg),
                            
                            const USONNumberedStep(
                              number: 2,
                              title: 'Remove Payment Methods:',
                              description: 'Safeguard your financial information by removing your payment methods associated with your account.',
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: USONSpacing.lg),
                      
                      // Additional Instructions
                      Text(
                        'Once these steps are complete, you can proceed with deleting your account.',
                        style: USONTextStyles.instructionText,
                      ),
                      const SizedBox(height: USONSpacing.md),
                      
                      Text(
                        'We appreciate your understanding and hope to serve you again in the future. If you have any questions or need assistance, please don\'t hesitate to contact our support team.',
                        style: USONTextStyles.instructionText,
                      ),
                      const SizedBox(height: USONSpacing.md),
                      
                      Text(
                        'Thank you for choosing our service.',
                        style: USONTextStyles.instructionText,
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: USONSpacing.lg),
              
              // Destructive Action Button
              USONPrimaryButton(
                text: 'Delete Account',
                isDestructive: true,
                isLoading: _isLoading,
                onPressed: _handleAction,
              ),
              
              const SizedBox(height: USONSpacing.md),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// THEME CONFIGURATION
// ============================================================================

class USONTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: USONColors.primary,
        surface: USONColors.cardBackground,
      ),
      scaffoldBackgroundColor: USONColors.background,
      fontFamily: USONTextStyles.fontFamily,
      appBarTheme: const AppBarTheme(
        backgroundColor: USONColors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: USONColors.textPrimary),
        titleTextStyle: USONTextStyles.pageTitle,
      ),
    );
  }
}

// ============================================================================
// MAIN APP (for demonstration)
// ============================================================================

void main() {
  runApp(const USONApp());
}

class USONApp extends StatelessWidget {
  const USONApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'USON Design System',
      theme: USONTheme.theme,
      home: const DestructiveActionScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
