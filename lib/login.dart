import 'package:flutter/material.dart';
import 'sign_in.dart';

/// USON Design System Colors
class USONColors {
  static const Color primary = Color(0xFF0B63D4);
  static const Color primaryDark = Color(0xFF0A52B0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFF808080);
  static const Color darkGray = Color(0xFF333333);
  static const Color overlayDark = Color.fromARGB(76, 0, 0, 0); // rgba(0,0,0,0.3)
}

/// USON Design System Typography
class USONTypography {
  static const TextStyle headingPrimary = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: USONColors.darkGray,
  );

  static const TextStyle headingSecondary = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: USONColors.mediumGray,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: USONColors.darkGray,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: USONColors.white,
  );
}

/// USON Design System Spacing Constants
class USONSpacing {
  static const double containerPadding = 18.0;
  static const double sectionGap = 28.0;
  static const double elementGap = 14.0;
  static const double topPadding = 22.0;
  static const double bottomPadding = 50.0;
  static const double heroImageHeight = 280.0;
  static const double borderRadius = 14.0;
  static const double buttonHeight = 48.0;
  static const double buttonPadding = 15.0;
}

/// USON Profile Card Widget
class USONProfileCard extends StatefulWidget {
  final String imageUrl;
  final String headline;
  final String description;
  final String buttonLabel;
  final VoidCallback onButtonPressed;
  final Color? primaryColor;

  const USONProfileCard({
    super.key,
    required this.imageUrl,
    required this.headline,
    required this.description,
    required this.buttonLabel,
    required this.onButtonPressed,
    this.primaryColor,
  });

  @override
  State<USONProfileCard> createState() => _USONProfileCardState();
}

class _USONProfileCardState extends State<USONProfileCard> {
  bool _isButtonHovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final containerWidth = isMobile
        ? double.infinity
        : (MediaQuery.of(context).size.width > 1024 ? 600.0 : 500.0);

    return Scaffold(
      backgroundColor: USONColors.lightGray,
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: containerWidth,
            padding: EdgeInsets.symmetric(
              horizontal: USONSpacing.containerPadding,
              vertical: USONSpacing.topPadding,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// Hero Image Section
                _buildHeroImage(),
                SizedBox(height: USONSpacing.sectionGap),

                /// Text Content Section
                _buildTextContent(),
                SizedBox(height: USONSpacing.sectionGap),

                /// Call-to-Action Button Section
                _buildActionButton(),
                SizedBox(height: USONSpacing.bottomPadding),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(USONSpacing.borderRadius),
      child: Stack(
        children: [
          Image.network(
            widget.imageUrl,
            height: USONSpacing.heroImageHeight,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: USONSpacing.heroImageHeight,
                width: double.infinity,
                color: USONColors.mediumGray,
                child: const Center(
                  child: Icon(
                    Icons.image_not_supported,
                    color: USONColors.white,
                    size: 40,
                  ),
                ),
              );
            },
          ),
          /// Optional: Dark overlay for depth
          Container(
            height: USONSpacing.heroImageHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  USONColors.overlayDark,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        /// Main Headline
        Text(
          widget.headline,
          textAlign: TextAlign.center,
          style: USONTypography.headingPrimary,
        ),
        SizedBox(height: USONSpacing.elementGap),

        /// Supporting Description
        Text(
          widget.description,
          textAlign: TextAlign.center,
          style: USONTypography.headingSecondary,
        ),
      ],
    );
  }

  Widget _buildActionButton() {
    final buttonColor = widget.primaryColor ?? USONColors.primary;
    final buttonColorDark = Color.alphaBlend(
      Colors.black.withValues(alpha: 26),
      buttonColor,
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isButtonHovered = true),
      onExit: (_) => setState(() => _isButtonHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        height: USONSpacing.buttonHeight,
        decoration: BoxDecoration(
          color: _isButtonHovered ? buttonColorDark : buttonColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: _isButtonHovered
              ? [
                  BoxShadow(
                    color: buttonColor.withValues(alpha: 77),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onButtonPressed,
            borderRadius: BorderRadius.circular(10),
            child: Center(
              child: Text(
                widget.buttonLabel,
                style: USONTypography.buttonText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Example Implementation
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'USON Design System',
      theme: ThemeData(
        primaryColor: USONColors.primary,
        useMaterial3: true,
      ),
      home: const ExampleScreen(),
    );
  }
}

class ExampleScreen extends StatelessWidget {
  const ExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return USONProfileCard(
      imageUrl:
          'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=500&h=300&fit=crop',
      headline: 'Never Get Stranded Again',
      description:
          'Instantly locate top-rated garages and service centers near you. Get directions, view services, and book help with a single tap.',
      buttonLabel: 'Login',
      onButtonPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const USONLoginScreen(),
          ),
        );
      },
    );
  }
}

/// Reusable Theme Extension
extension USONThemeExtension on BuildContext {
  TextStyle get headingPrimary => USONTypography.headingPrimary;
  TextStyle get headingSecondary => USONTypography.headingSecondary;
  TextStyle get bodyText => USONTypography.bodyText;
  TextStyle get buttonText => USONTypography.buttonText;
}