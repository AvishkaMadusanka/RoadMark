import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// USON Support Center Design System Colors
class USONSupportColors {
  static const Color primaryBlue = Color(0xFF0B63D4);
  static const Color primaryBlueDark = Color(0xFF0A52B0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  static const Color charcoal = Color(0xFF212121);
  static const Color borderGray = Color(0xFFD0D0D0);
  static const Color dividerGray = Color(0xFFD0D0D0);
  static const Color iconGray = Color(0xFF757575);
  static const Color placeholderText = Color(0xFF999999);
}

/// USON Support Center Typography
class USONSupportTypography {
  static const TextStyle pageTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: USONSupportColors.charcoal,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: USONSupportColors.charcoal,
  );

  static const TextStyle cardDetail = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: USONSupportColors.charcoal,
  );

  static const TextStyle cardDescription = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: USONSupportColors.darkGray,
  );

  static const TextStyle linkText = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: USONSupportColors.charcoal,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: USONSupportColors.darkGray,
  );
}

/// USON Support Center Spacing Constants
class USONSupportSpacing {
  static const double headerHeight = 56.0;
  static const double headerPadding = 14.0;
  static const double backArrowSize = 26.0;
  static const double headerGap = 14.0;
  static const double dividerHeight = 1.0;
  static const double dividerMarginVertical = 18.0;
  static const double containerPaddingHorizontal = 20.0;
  static const double containerPaddingVertical = 24.0;
  static const double cardPadding = 18.0;
  static const double cardMarginBottom = 14.0;
  static const double cardIconGap = 14.0;
  static const double cardIconSize = 24.0;
  static const double contentGap = 6.0;
  static const double cardBorderRadius = 9.0;
  static const double cardBorderWidth = 1.0;
}

/// Contact Option Model
class ContactOption {
  final String id;
  final IconData icon;
  final String title;
  final String detail;
  final String? description;
  final ContactType type;
  final String? actionValue;

  ContactOption({
    required this.id,
    required this.icon,
    required this.title,
    required this.detail,
    this.description,
    required this.type,
    this.actionValue,
  });
}

/// Contact Type Enum
enum ContactType {
  phone,
  email,
  link,
}

/// USON Support Contact Card Widget
class USONSupportContactCard extends StatefulWidget {
  final ContactOption option;
  final VoidCallback onTap;

  const USONSupportContactCard({
    super.key,
    required this.option,
    required this.onTap,
  });

  @override
  State<USONSupportContactCard> createState() =>
      _USONSupportContactCardState();
}

class _USONSupportContactCardState extends State<USONSupportContactCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: EdgeInsets.all(USONSupportSpacing.cardPadding),
          margin: EdgeInsets.only(
            bottom: USONSupportSpacing.cardMarginBottom,
          ),
          decoration: BoxDecoration(
            color: USONSupportColors.cardBackground,
            border: Border.all(
              color: _isHovered
                  ? USONSupportColors.primaryBlue
                  : USONSupportColors.borderGray,
              width: USONSupportSpacing.cardBorderWidth,
            ),
            borderRadius: BorderRadius.circular(
              USONSupportSpacing.cardBorderRadius,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Icon
              Container(
                margin: const EdgeInsets.only(top: 2),
                child: Icon(
                  widget.option.icon,
                  size: USONSupportSpacing.cardIconSize,
                  color: USONSupportColors.iconGray,
                ),
              ),
              SizedBox(width: USONSupportSpacing.cardIconGap),

              /// Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title
                    Text(
                      widget.option.title,
                      style: USONSupportTypography.cardTitle,
                    ),
                    SizedBox(height: USONSupportSpacing.contentGap),

                    /// Detail
                    Text(
                      widget.option.detail,
                      style: USONSupportTypography.cardDetail,
                    ),

                    /// Optional Description
                    if (widget.option.description != null) ...[
                      SizedBox(height: USONSupportSpacing.contentGap),
                      Text(
                        widget.option.description!,
                        style: USONSupportTypography.cardDescription,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// USON Support Center Screen
class USONSupportCenterScreen extends StatefulWidget {
  final VoidCallback? onBackPressed;

  const USONSupportCenterScreen({
    super.key,
    this.onBackPressed,
  });

  @override
  State<USONSupportCenterScreen> createState() =>
      _USONSupportCenterScreenState();
}

class _USONSupportCenterScreenState extends State<USONSupportCenterScreen> {
  late List<ContactOption> _contactOptions;

  @override
  void initState() {
    super.initState();
    _initializeContactOptions();
  }

  void _initializeContactOptions() {
    _contactOptions = [
      ContactOption(
        id: 'chat',
        icon: Icons.chat_bubble_outline,
        title: 'Chat with us',
        detail: '+94 71123 4567',
        type: ContactType.phone,
        actionValue: '+94711234567',
      ),
      ContactOption(
        id: 'email',
        icon: Icons.mail_outline,
        title: 'Email',
        detail: 'support@roadmark.lk',
        type: ContactType.email,
        actionValue: 'support@roadmark.lk',
      ),
      ContactOption(
        id: 'faq',
        icon: Icons.info_outline,
        title: 'For any further support..',
        detail: 'Click Here..',
        type: ContactType.link,
        actionValue: 'https://www.example.com/support',
      ),
    ];
  }

  void _handleBackPressed() {
    widget.onBackPressed?.call();
    Navigator.pop(context);
  }

  Future<void> _handleContactTap(ContactOption option) async {
    try {
      switch (option.type) {
        case ContactType.phone:
          final phoneUrl = 'tel:${option.actionValue}';
          if (await canLaunchUrl(Uri.parse(phoneUrl))) {
            await launchUrl(Uri.parse(phoneUrl));
          } else {
            _showSnackBar('Could not launch phone dialer');
          }
          break;

        case ContactType.email:
          final emailUrl = 'mailto:${option.actionValue}';
          if (await canLaunchUrl(Uri.parse(emailUrl))) {
            await launchUrl(Uri.parse(emailUrl));
          } else {
            _showSnackBar('Could not launch email client');
          }
          break;

        case ContactType.link:
          final url = option.actionValue ?? '';
          if (await canLaunchUrl(Uri.parse(url))) {
            await launchUrl(
              Uri.parse(url),
              mode: LaunchMode.externalApplication,
            );
          } else {
            _showSnackBar('Could not open link');
          }
          break;
      }
    } catch (e) {
      _showSnackBar('Error: $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: USONSupportColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: USONSupportColors.white,
        leading: GestureDetector(
          onTap: _handleBackPressed,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Icon(
              Icons.arrow_back,
              color: USONSupportColors.charcoal,
              size: USONSupportSpacing.backArrowSize,
            ),
          ),
        ),
        title: Text(
          'Support Center',
          style: USONSupportTypography.pageTitle,
        ),
        centerTitle: false,
        titleSpacing: 12,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Divider
            Divider(
              height: 1,
              color: USONSupportColors.dividerGray,
              thickness: 1,
            ),
            SizedBox(height: USONSupportSpacing.dividerMarginVertical),

            /// Contact Options
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: USONSupportSpacing.containerPaddingHorizontal,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  _contactOptions.length,
                  (index) {
                    final option = _contactOptions[index];
                    return USONSupportContactCard(
                      option: option,
                      onTap: () => _handleContactTap(option),
                    );
                  },
                ),
              ),
            ),

            /// Bottom Padding
            SizedBox(
              height: MediaQuery.of(context).padding.bottom + 20,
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
      title: 'USON Support Center',
      theme: ThemeData(
        primaryColor: USONSupportColors.primaryBlue,
        useMaterial3: true,
        scaffoldBackgroundColor: USONSupportColors.white,
      ),
      home: const USONSupportCenterScreen(),
    );
  }
}