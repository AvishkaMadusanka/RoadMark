import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'sign_up_c.dart';
import 'sign_up_s.dart';
import 'admin_login.dart';

/// USON Choice Selection Design System Colors
class USONChoiceColors {
  static const Color primaryBlue = Color(0xFF0B63D4);
  static const Color primaryBlueDark = Color(0xFF0A52B0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF0F0F0);
  static const Color mediumGray = Color(0xFFD3D3D3);
  static const Color darkGray = Color(0xFF808080);
  static const Color charcoal = Color(0xFF333333);
  static const Color checkboxUnchecked = Color(0xFFE0E0E0);
  static const Color checkboxBorder = Color(0xFFB0B0B0);
  static const Color hoverBackground = Color(0xFFF9F9F9);
}

/// USON Choice Selection Typography
class USONChoiceTypography {
  static const TextStyle mainHeading = TextStyle(
    fontSize: 38,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: USONChoiceColors.charcoal,
  );

  static const TextStyle choiceLabel = TextStyle(
    fontSize: 17.5,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: USONChoiceColors.charcoal,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Color(0xFF666666),
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16.5,
    fontWeight: FontWeight.w600,
    color: USONChoiceColors.white,
  );
}

/// USON Choice Selection Spacing Constants
class USONChoiceSpacing {
  static const double containerMaxWidth = 450.0;
  static const double containerPaddingSides = 28.0;
  static const double containerPaddingTop = 40.0;
  static const double containerPaddingBottom = 56.0;
  static const double logoHeight = 95.0;
  static const double logoMarginBottom = 18.0;
  static const double headingMarginBottom = 50.0;
  static const double choiceContainerMarginTop = 50.0;
  static const double choiceItemHeight = 66.0;
  static const double choiceItemMarginBottom = 30.0;
  static const double choiceItemPadding = 18.0;
  static const double primaryButtonMarginTop = 64.0;
  static const double checkboxSize = 24.0;
  static const double checkboxMarginRight = 19.0;
  static const double borderRadius = 10.0;
  static const double buttonHeight = 50.0;
  static const double focusBorderWidth = 3.0;
}

/// USON Choice Model
class USONChoice {
  final String id;
  final String label;
  final String? description;

  USONChoice({
    required this.id,
    required this.label,
    this.description,
  });
}

/// USON Custom Checkbox Widget
class USONCustomCheckbox extends StatefulWidget {
  final bool isChecked;
  final ValueChanged<bool> onChanged;
  final bool hasFocus;

  const USONCustomCheckbox({
    super.key,
    required this.isChecked,
    required this.onChanged,
    this.hasFocus = false,
  });

  @override
  State<USONCustomCheckbox> createState() => _USONCustomCheckboxState();
}

class _USONCustomCheckboxState extends State<USONCustomCheckbox>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    if (widget.isChecked) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(USONCustomCheckbox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isChecked != oldWidget.isChecked) {
      if (widget.isChecked) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onChanged(!widget.isChecked),
      child: Container(
        width: USONChoiceSpacing.checkboxSize,
        height: USONChoiceSpacing.checkboxSize,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: widget.isChecked
                ? USONChoiceColors.primaryBlue
                : USONChoiceColors.checkboxBorder,
            width: 2,
          ),
          color: widget.isChecked
              ? USONChoiceColors.primaryBlue
              : USONChoiceColors.checkboxUnchecked,
          boxShadow: widget.hasFocus
              ? [
                  BoxShadow(
                    color: USONChoiceColors.primaryBlue.withValues(alpha: 38),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ]
              : [],
        ),
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Center(
              child: Transform.scale(
                scale: _animationController.value,
                child: Icon(
                  Icons.check_rounded,
                  color: USONChoiceColors.white,
                  size: 16,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// USON Choice Item Widget
class USONChoiceItem extends StatefulWidget {
  final USONChoice choice;
  final bool isSelected;
  final ValueChanged<bool> onSelected;
  final VoidCallback onFocus;
  final VoidCallback onUnfocus;

  const USONChoiceItem({
    super.key,
    required this.choice,
    required this.isSelected,
    required this.onSelected,
    required this.onFocus,
    required this.onUnfocus,
  });

  @override
  State<USONChoiceItem> createState() => _USONChoiceItemState();
}

class _USONChoiceItemState extends State<USONChoiceItem> {
  bool _isHovered = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (_focusNode.hasFocus) {
      widget.onFocus();
    } else {
      widget.onUnfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {
          _focusNode.requestFocus();
          widget.onSelected(!widget.isSelected);
        },
        child: Focus(
          focusNode: _focusNode,
          onKeyEvent: (node, event) {
            if (event is KeyDownEvent &&
                (event.logicalKey == LogicalKeyboardKey.space ||
                    event.logicalKey == LogicalKeyboardKey.enter)) {
              widget.onSelected(!widget.isSelected);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: Container(
            height: USONChoiceSpacing.choiceItemHeight,
            padding: EdgeInsets.symmetric(
              horizontal: USONChoiceSpacing.choiceItemPadding,
              vertical: USONChoiceSpacing.choiceItemPadding,
            ),
            decoration: BoxDecoration(
              color: _isHovered
                  ? USONChoiceColors.hoverBackground
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border(
                bottom: BorderSide(
                  color: USONChoiceColors.mediumGray.withValues(alpha: 51),
                  width: 0.5,
                ),
              ),
            ),
            child: Row(
              children: [
                /// Checkbox
                USONCustomCheckbox(
                  isChecked: widget.isSelected,
                  onChanged: widget.onSelected,
                  hasFocus: _focusNode.hasFocus,
                ),
                SizedBox(width: USONChoiceSpacing.checkboxMarginRight),

                /// Label
                Expanded(
                  child: Text(
                    widget.choice.label,
                    style: USONChoiceTypography.choiceLabel,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// USON Choice Selection Screen
class USONChoiceSelectionScreen extends StatefulWidget {
  final String heading;
  final List<USONChoice> choices;
  final String buttonLabel;
  final ValueChanged<Set<String>> onConfirm;
  final bool singleSelection;
  final bool disableButtonUntilSelection;

  const USONChoiceSelectionScreen({
    super.key,
    required this.heading,
    required this.choices,
    this.buttonLabel = 'Done',
    required this.onConfirm,
    this.singleSelection = true,
    this.disableButtonUntilSelection = false,
  });

  @override
  State<USONChoiceSelectionScreen> createState() =>
      _USONChoiceSelectionScreenState();
}

class _USONChoiceSelectionScreenState extends State<USONChoiceSelectionScreen> {
  late Set<String> _selectedChoices;
  late Map<String, bool> _focusedChoices;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedChoices = {};
    _focusedChoices = {for (var choice in widget.choices) choice.id: false};
  }

  void _handleChoiceSelection(String choiceId, bool isSelected) {
    setState(() {
      if (widget.singleSelection) {
        _selectedChoices.clear();
        if (isSelected) {
          _selectedChoices.add(choiceId);
        }
      } else {
        if (isSelected) {
          _selectedChoices.add(choiceId);
        } else {
          _selectedChoices.remove(choiceId);
        }
      }
    });
  }

  void _handleConfirm() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() => _isLoading = false);
    widget.onConfirm(_selectedChoices);
  }

  bool get _isConfirmEnabled {
    if (!widget.disableButtonUntilSelection) return true;
    return _selectedChoices.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: USONChoiceColors.lightGray,
      appBar: AppBar(
        backgroundColor: USONChoiceColors.lightGray,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: USONChoiceColors.charcoal),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16.0 : USONChoiceSpacing.containerPaddingSides,
              vertical: USONChoiceSpacing.containerPaddingTop,
            ),
            child: Center(
              child: SizedBox(
                width: isMobile ? double.infinity : USONChoiceSpacing.containerMaxWidth,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Logo/Brand
                    _buildLogo(),
                    SizedBox(height: USONChoiceSpacing.logoMarginBottom),

                    /// Main Heading
                    Text(
                      widget.heading,
                      style: USONChoiceTypography.mainHeading,
                    ),
                    SizedBox(height: USONChoiceSpacing.headingMarginBottom),

                    /// Choice Items Container
                    Column(
                      children: List.generate(
                        widget.choices.length,
                        (index) {
                          final choice = widget.choices[index];
                          return Column(
                            children: [
                              USONChoiceItem(
                                choice: choice,
                                isSelected: _selectedChoices.contains(choice.id),
                                onSelected: (isSelected) =>
                                    _handleChoiceSelection(choice.id, isSelected),
                                onFocus: () {
                                  setState(() =>
                                      _focusedChoices[choice.id] = true);
                                },
                                onUnfocus: () {
                                  setState(() =>
                                      _focusedChoices[choice.id] = false);
                                },
                              ),
                              if (index < widget.choices.length - 1)
                                SizedBox(
                                    height:
                                        USONChoiceSpacing.choiceItemMarginBottom /
                                            2),
                            ],
                          );
                        },
                      ),
                    ),
                    SizedBox(height: USONChoiceSpacing.primaryButtonMarginTop),

                    /// Primary Button
                    _buildConfirmButton(),
                    SizedBox(height: USONChoiceSpacing.containerPaddingBottom),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      height: USONChoiceSpacing.logoHeight,
      alignment: Alignment.center,
      child: Image.asset(
        'assets/logo.png', // Replace with your logo
        height: USONChoiceSpacing.logoHeight,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: USONChoiceSpacing.logoHeight,
            decoration: BoxDecoration(
              color: USONChoiceColors.mediumGray.withValues(alpha: 51),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Icon(
                Icons.business,
                size: 50,
                color: USONChoiceColors.darkGray,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildConfirmButton() {
    return MouseRegion(
      onEnter: (_) => setState(() {}),
      onExit: (_) => setState(() {}),
      child: GestureDetector(
        onTap: _isConfirmEnabled && !_isLoading ? _handleConfirm : null,
        child: Container(
          width: double.infinity,
          height: USONChoiceSpacing.buttonHeight,
          decoration: BoxDecoration(
            color: _isConfirmEnabled
                ? USONChoiceColors.primaryBlue
                : USONChoiceColors.mediumGray,
            borderRadius: BorderRadius.circular(USONChoiceSpacing.borderRadius),
            boxShadow: _isConfirmEnabled
                ? [
                    BoxShadow(
                      color: USONChoiceColors.primaryBlue.withValues(alpha: 38),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: _isLoading
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _isConfirmEnabled
                            ? USONChoiceColors.white
                            : USONChoiceColors.darkGray,
                      ),
                    ),
                  )
                : Text(
                    widget.buttonLabel,
                    style: USONChoiceTypography.buttonText.copyWith(
                      color: _isConfirmEnabled
                          ? USONChoiceColors.white
                          : Color(0xFF999999),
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
      title: 'USON Choice Selection',
      theme: ThemeData(
        primaryColor: USONChoiceColors.primaryBlue,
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
    return USONChoiceSelectionScreen(
      heading: 'Choice',
      choices: [
        USONChoice(
          id: 'admin',
          label: 'Admin',
        ),
        USONChoice(
          id: 'shop',
          label: 'Shop',
        ),
        USONChoice(
          id: 'customer',
          label: 'Customer',
        ),
      ],
      buttonLabel: 'Done',
      singleSelection: true,
      disableButtonUntilSelection: true,
      onConfirm: (selected) {
        if (selected.contains('admin')) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AdminLoginScreen(),
            ),
          );
          return;
        }

        if (selected.contains('customer')) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const USONSignUpScreen(),
            ),
          );
          return;
        }

        if (selected.contains('shop_owner')) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const USONShopOwnerSignUpScreen(),
            ),
          );
          return;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a role to continue.')),
        );
      },
    );
  }
}