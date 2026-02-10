import 'package:flutter/material.dart';
import 'models/customer.dart';
import 'models/database_helper.dart';
import 'sign_in.dart';

/// USON Sign-Up Design System Colors
class USONSignUpColors {
  static const Color primaryBlue = Color(0xFF0B63D4);
  static const Color primaryBlueDark = Color(0xFF0A52B0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF0F0F0);
  static const Color inputGray = Color(0xFFE8E8E8);
  static const Color mediumGray = Color(0xFFD3D3D3);
  static const Color darkGray = Color(0xFF808080);
  static const Color charcoal = Color(0xFF333333);
  static const Color iconGray = Color(0xFF808080);
  static const Color placeholderText = Color(0xFF999999);
  static const Color errorRed = Color(0xFFD32F2F);
  static const Color successGreen = Color(0xFF4CAF50);
}

/// USON Sign-Up Typography
class USONSignUpTypography {
  static const TextStyle fieldLabel = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: USONSignUpColors.charcoal,
  );

  static const TextStyle placeholder = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    color: USONSignUpColors.placeholderText,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16.5,
    fontWeight: FontWeight.w600,
    color: USONSignUpColors.white,
  );

  static const TextStyle errorText = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: USONSignUpColors.errorRed,
  );
}

/// USON Sign-Up Spacing Constants
class USONSignUpSpacing {
  static const double containerMaxWidth = 440.0;
  static const double containerPaddingSides = 28.0;
  static const double containerPaddingTop = 40.0;
  static const double containerPaddingBottom = 50.0;
  static const double profileImageWidth = 130.0;
  static const double profileImageHeight = 130.0;
  static const double profileImageMarginBottom = 28.0;
  static const double labelMarginBottom = 9.0;
  static const double formFieldMarginBottom = 22.0;
  static const double primaryButtonMarginTop = 32.0;
  static const double inputHeight = 50.0;
  static const double inputPadding = 14.0;
  static const double inputPaddingWithIcon = 42.0;
  static const double iconSize = 19.0;
  static const double borderRadius = 10.0;
  static const double buttonBorderRadius = 9.0;
}

/// USON Sign-Up Form Field Model
class USONSignUpFieldModel {
  final String label;
  final String hint;
  final IconData? prefixIcon;
  final bool isPassword;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;

  USONSignUpFieldModel({
    required this.label,
    required this.hint,
    this.prefixIcon,
    this.isPassword = false,
    required this.controller,
    this.validator,
    this.onChanged,
    this.textInputAction,
    this.onSubmitted,
  });
}

/// USON Sign-Up Form Field Widget
class USONSignUpFormField extends StatefulWidget {
  final USONSignUpFieldModel fieldModel;
  final bool showError;
  final String? errorMessage;

  const USONSignUpFormField({
    super.key,
    required this.fieldModel,
    this.showError = false,
    this.errorMessage,
  });

  @override
  State<USONSignUpFormField> createState() => _USONSignUpFormFieldState();
}

class _USONSignUpFormFieldState extends State<USONSignUpFormField> {
  late bool _obscureText;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.fieldModel.isPassword;
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label
        Text(
          widget.fieldModel.label,
          style: USONSignUpTypography.fieldLabel,
        ),
        SizedBox(height: USONSignUpSpacing.labelMarginBottom),

        /// Input Field
        Focus(
          onFocusChange: (hasFocus) => setState(() {}),
          child: Container(
            height: USONSignUpSpacing.inputHeight,
            decoration: BoxDecoration(
              color: _focusNode.hasFocus
                  ? Color(0xFFE0E0E0)
                  : USONSignUpColors.inputGray,
              borderRadius: BorderRadius.circular(USONSignUpSpacing.borderRadius),
              border: Border.all(
                color: widget.showError
                    ? USONSignUpColors.errorRed
                    : Colors.transparent,
                width: 1,
              ),
            ),
            child: TextField(
              focusNode: _focusNode,
              controller: widget.fieldModel.controller,
              obscureText: _obscureText,
              onChanged: widget.fieldModel.onChanged,
              textInputAction: widget.fieldModel.textInputAction,
              onSubmitted: widget.fieldModel.onSubmitted,
              keyboardType: _getKeyboardType(),
              decoration: InputDecoration(
                hintText: widget.fieldModel.hint,
                hintStyle: USONSignUpTypography.placeholder,
                border: InputBorder.none,
                prefixIcon: widget.fieldModel.prefixIcon != null
                    ? Icon(
                        widget.fieldModel.prefixIcon,
                        color: USONSignUpColors.iconGray,
                        size: USONSignUpSpacing.iconSize,
                      )
                    : null,
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
                suffixIcon: widget.fieldModel.isPassword
                    ? GestureDetector(
                        onTap: () => setState(() => _obscureText = !_obscureText),
                        child: Icon(
                          _obscureText
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: USONSignUpColors.iconGray,
                          size: USONSignUpSpacing.iconSize,
                        ),
                      )
                    : null,
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: USONSignUpSpacing.inputPadding,
                  vertical: USONSignUpSpacing.inputPadding,
                ),
              ),
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w400,
                color: USONSignUpColors.charcoal,
              ),
            ),
          ),
        ),

        /// Error Message
        if (widget.showError && widget.errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Text(
              widget.errorMessage!,
              style: USONSignUpTypography.errorText,
            ),
          ),
      ],
    );
  }

  TextInputType _getKeyboardType() {
    if (widget.fieldModel.label.contains('Email')) {
      return TextInputType.emailAddress;
    } else if (widget.fieldModel.label.contains('Phone')) {
      return TextInputType.phone;
    } else if (widget.fieldModel.label.contains('Name')) {
      return TextInputType.text;
    }
    return TextInputType.text;
  }
}

/// USON Sign-Up Button
class USONSignUpButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool enabled;

  const USONSignUpButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
  });

  @override
  State<USONSignUpButton> createState() => _USONSignUpButtonState();
}

class _USONSignUpButtonState extends State<USONSignUpButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.enabled && !widget.isLoading ? widget.onPressed : null,
        child: Container(
          height: USONSignUpSpacing.inputHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: widget.enabled
                ? (_isHovered
                    ? USONSignUpColors.primaryBlueDark
                    : USONSignUpColors.primaryBlue)
                : USONSignUpColors.mediumGray,
            borderRadius: BorderRadius.circular(USONSignUpSpacing.buttonBorderRadius),
            boxShadow: _isHovered && widget.enabled
                ? [
                    BoxShadow(
                      color: USONSignUpColors.primaryBlue.withValues(alpha: 64),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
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
                            ? USONSignUpColors.white
                            : USONSignUpColors.darkGray,
                      ),
                    ),
                  )
                : Text(
                    widget.label,
                    style: USONSignUpTypography.buttonText,
                  ),
          ),
        ),
      ),
    );
  }
}

/// USON Sign-Up Screen
class USONSignUpScreen extends StatefulWidget {
  final VoidCallback? onSignUpSuccess;
  final VoidCallback? onLoginPressed;

  const USONSignUpScreen({
    super.key,
    this.onSignUpSuccess,
    this.onLoginPressed,
  });

  @override
  State<USONSignUpScreen> createState() => _USONSignUpScreenState();
}

class _USONSignUpScreenState extends State<USONSignUpScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  bool _isLoading = false;
  final Map<String, bool> _fieldErrors = {
    'firstName': false,
    'lastName': false,
    'phone': false,
    'email': false,
    'password': false,
    'confirmPassword': false,
  };
  final Map<String, String?> _errorMessages = {
    'firstName': null,
    'lastName': null,
    'phone': null,
    'email': null,
    'password': null,
    'confirmPassword': null,
  };

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return emailRegex.hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^[\d\s\-\+\(\)]{10,}$');
    return phoneRegex.hasMatch(phone);
  }

  void _validateAndSubmit() {
    setState(() {
      _fieldErrors['firstName'] = _firstNameController.text.isEmpty;
      _fieldErrors['lastName'] = _lastNameController.text.isEmpty;
      _fieldErrors['phone'] = _phoneController.text.isEmpty ||
          !_isValidPhone(_phoneController.text);
      _fieldErrors['email'] = _emailController.text.isEmpty ||
          !_isValidEmail(_emailController.text);
      _fieldErrors['password'] = _passwordController.text.isEmpty ||
          _passwordController.text.length < 6;
      _fieldErrors['confirmPassword'] =
          _confirmPasswordController.text != _passwordController.text;

      if (_fieldErrors['firstName']!) {
        _errorMessages['firstName'] = 'First name is required';
      }
      if (_fieldErrors['lastName']!) {
        _errorMessages['lastName'] = 'Last name is required';
      }
      if (_fieldErrors['phone']!) {
        _errorMessages['phone'] = 'Enter a valid phone number';
      }
      if (_fieldErrors['email']!) {
        _errorMessages['email'] = 'Enter a valid email address';
      }
      if (_fieldErrors['password']!) {
        _errorMessages['password'] = 'Password must be at least 6 characters';
      }
      if (_fieldErrors['confirmPassword']!) {
        _errorMessages['confirmPassword'] = 'Passwords do not match';
      }
    });

    if (!_fieldErrors.containsValue(true)) {
      _submitSignUp();
    }
  }

  void _submitSignUp() async {
    setState(() => _isLoading = true);
    
    try {
      // Create customer object
      final customer = Customer(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        phone: _phoneController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );

      // Insert into database
      final databaseHelper = DatabaseHelper();
      await databaseHelper.insertCustomer(customer);

      setState(() => _isLoading = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account created successfully!')),
        );
        // Redirect to Sign In screen
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => const USONLoginScreen(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: USONSignUpColors.lightGray,
      appBar: AppBar(
        backgroundColor: USONSignUpColors.lightGray,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: USONSignUpColors.charcoal),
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
              horizontal: isMobile ? 16.0 : USONSignUpSpacing.containerPaddingSides,
              vertical: USONSignUpSpacing.containerPaddingTop,
            ),
            child: Center(
              child: SizedBox(
                width: isMobile
                    ? double.infinity
                    : USONSignUpSpacing.containerMaxWidth,
                child: FocusTraversalGroup(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// Profile Image
                      _buildProfileImage(),
                      SizedBox(height: USONSignUpSpacing.profileImageMarginBottom),

                      /// First Name Field
                      USONSignUpFormField(
                        fieldModel: USONSignUpFieldModel(
                          label: 'First Name',
                          hint: 'Enter First Name',
                          prefixIcon: Icons.person_outline_rounded,
                          controller: _firstNameController,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['firstName'] = false);
                          },
                        ),
                        showError: _fieldErrors['firstName'] ?? false,
                        errorMessage: _errorMessages['firstName'],
                      ),
                      SizedBox(height: USONSignUpSpacing.formFieldMarginBottom),

                      /// Last Name Field
                      USONSignUpFormField(
                        fieldModel: USONSignUpFieldModel(
                          label: 'Last Name',
                          hint: 'Enter Last Name',
                          prefixIcon: Icons.person_outline_rounded,
                          controller: _lastNameController,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['lastName'] = false);
                          },
                        ),
                        showError: _fieldErrors['lastName'] ?? false,
                        errorMessage: _errorMessages['lastName'],
                      ),
                      SizedBox(height: USONSignUpSpacing.formFieldMarginBottom),

                      /// Phone Number Field
                      USONSignUpFormField(
                        fieldModel: USONSignUpFieldModel(
                          label: 'Phone No',
                          hint: 'Enter your Phone No',
                          prefixIcon: Icons.phone_outlined,
                          controller: _phoneController,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['phone'] = false);
                          },
                        ),
                        showError: _fieldErrors['phone'] ?? false,
                        errorMessage: _errorMessages['phone'],
                      ),
                      SizedBox(height: USONSignUpSpacing.formFieldMarginBottom),

                      /// Email Field
                      USONSignUpFormField(
                        fieldModel: USONSignUpFieldModel(
                          label: 'Email',
                          hint: 'Enter email',
                          prefixIcon: Icons.mail_outline_rounded,
                          controller: _emailController,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['email'] = false);
                          },
                        ),
                        showError: _fieldErrors['email'] ?? false,
                        errorMessage: _errorMessages['email'],
                      ),
                      SizedBox(height: USONSignUpSpacing.formFieldMarginBottom),

                      /// Password Field
                      USONSignUpFormField(
                        fieldModel: USONSignUpFieldModel(
                          label: 'Password',
                          hint: 'Enter your password',
                          prefixIcon: Icons.lock_outline_rounded,
                          isPassword: true,
                          controller: _passwordController,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['password'] = false);
                          },
                        ),
                        showError: _fieldErrors['password'] ?? false,
                        errorMessage: _errorMessages['password'],
                      ),
                      SizedBox(height: USONSignUpSpacing.formFieldMarginBottom),

                      /// Confirm Password Field
                      USONSignUpFormField(
                        fieldModel: USONSignUpFieldModel(
                          label: 'Re Enter Password',
                          hint: 'Enter your password',
                          prefixIcon: Icons.lock_outline_rounded,
                          isPassword: true,
                          controller: _confirmPasswordController,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _validateAndSubmit(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['confirmPassword'] = false);
                          },
                        ),
                        showError: _fieldErrors['confirmPassword'] ?? false,
                        errorMessage: _errorMessages['confirmPassword'],
                      ),
                      SizedBox(height: USONSignUpSpacing.primaryButtonMarginTop),

                      /// Sign Up Button
                      USONSignUpButton(
                        label: 'Sign up',
                        isLoading: _isLoading,
                        enabled: !_isLoading,
                        onPressed: _validateAndSubmit,
                      ),
                      SizedBox(height: USONSignUpSpacing.containerPaddingBottom),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    return Container(
      width: USONSignUpSpacing.profileImageWidth,
      height: USONSignUpSpacing.profileImageHeight,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: USONSignUpColors.charcoal,
          width: 2.5,
        ),
        color: USONSignUpColors.lightGray,
      ),
      child: Image.asset(
        'assets/logo.png',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Icon(
              Icons.business,
              size: 60,
              color: USONSignUpColors.darkGray,
            ),
          );
        },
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
      title: 'USON Sign Up',
      theme: ThemeData(
        primaryColor: USONSignUpColors.primaryBlue,
        useMaterial3: true,
      ),
      home: USONSignUpScreen(
        onSignUpSuccess: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Redirecting to dashboard...')),
          );
        },
        onLoginPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Redirect to login')),
          );
        },
      ),
    );
  }
}