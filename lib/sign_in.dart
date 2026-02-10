import 'dart:math';
import 'package:flutter/material.dart';
import 'choice.dart';
import 'sign_up_c.dart';
import 'sign_up_s.dart';
import 'models/database_helper.dart';
import 'models/customer.dart';
import 'models/shop_owner.dart';
import 'models/admin.dart';
import 'admin_login.dart';
import 'c_home.dart';
import 's_home.dart';

/// USON Authentication Design System Colors
class USONAuthColors {
  static const Color primaryBlue = Color(0xFF0B63D4);
  static const Color primaryBlueDark = Color(0xFF0A52B0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF0F0F0);
  static const Color mediumGray = Color(0xFFD3D3D3);
  static const Color darkGray = Color(0xFF808080);
  static const Color charcoal = Color(0xFF333333);
  static const Color iconGray = Color(0xFF808080);
  static const Color placeholderText = Color(0xFF999999);
  static const Color errorRed = Color(0xFFD32F2F);
  static const Color successGreen = Color(0xFF4CAF50);
}

/// USON Authentication Typography
class USONAuthTypography {
  static const TextStyle mainHeading = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: USONAuthColors.charcoal,
  );

  static const TextStyle fieldLabel = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: USONAuthColors.charcoal,
  );

  static const TextStyle placeholder = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    color: USONAuthColors.placeholderText,
  );

  static const TextStyle linkText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: USONAuthColors.primaryBlue,
  );

  static const TextStyle captionText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Color(0xFF666666),
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16.5,
    fontWeight: FontWeight.w600,
    color: USONAuthColors.white,
  );

  static const TextStyle errorText = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: USONAuthColors.errorRed,
  );
}

/// USON Authentication Spacing Constants
class USONAuthSpacing {
  static const double containerMaxWidth = 440.0;
  static const double containerPaddingSides = 28.0;
  static const double containerPaddingTop = 36.0;
  static const double containerPaddingBottom = 50.0;
  static const double logoHeight = 90.0;
  static const double logoMarginBottom = 12.0;
  static const double headingMarginBottom = 30.0;
  static const double formFieldMarginBottom = 22.0;
  static const double labelMarginBottom = 9.0;
  static const double primaryButtonMarginTop = 30.0;
  static const double secondaryActionsMarginTop = 22.0;
  static const double footerMarginTop = 44.0;
  static const double inputHeight = 50.0;
  static const double inputPadding = 14.0;
  static const double inputPaddingWithIcon = 42.0;
  static const double iconSize = 19.0;
  static const double borderRadius = 10.0;
  static const double buttonBorderRadius = 9.0;
}

/// USON Auth Form Field Model
class USONFormFieldModel {
  final String label;
  final String hint;
  final IconData? prefixIcon;
  final bool isPassword;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;

  USONFormFieldModel({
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

/// USON Auth Form Field Widget
class USONAuthFormField extends StatefulWidget {
  final USONFormFieldModel fieldModel;
  final bool showError;
  final String? errorMessage;

  const USONAuthFormField({
    super.key,
    required this.fieldModel,
    this.showError = false,
    this.errorMessage,
  });

  @override
  State<USONAuthFormField> createState() => _USONAuthFormFieldState();
}

class _USONAuthFormFieldState extends State<USONAuthFormField> {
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
          style: USONAuthTypography.fieldLabel,
        ),
        SizedBox(height: USONAuthSpacing.labelMarginBottom),

        /// Input Field
        Focus(
          onFocusChange: (hasFocus) => setState(() {}),
          child: Container(
            height: USONAuthSpacing.inputHeight,
            decoration: BoxDecoration(
              color: _focusNode.hasFocus
                  ? Color(0xFFE0E0E0)
                  : USONAuthColors.mediumGray.withValues(alpha: 77),
              borderRadius: BorderRadius.circular(USONAuthSpacing.borderRadius),
              border: Border.all(
                color: widget.showError
                    ? USONAuthColors.errorRed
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
              decoration: InputDecoration(
                hintText: widget.fieldModel.hint,
                hintStyle: USONAuthTypography.placeholder,
                border: InputBorder.none,
                prefixIcon: widget.fieldModel.prefixIcon != null
                    ? Icon(
                        widget.fieldModel.prefixIcon,
                        color: USONAuthColors.iconGray,
                        size: USONAuthSpacing.iconSize,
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
                          color: USONAuthColors.iconGray,
                          size: USONAuthSpacing.iconSize,
                        ),
                      )
                    : null,
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: USONAuthSpacing.inputPadding,
                  vertical: USONAuthSpacing.inputPadding,
                ),
              ),
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w400,
                color: USONAuthColors.charcoal,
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
              style: USONAuthTypography.errorText,
            ),
          ),
      ],
    );
  }
}

/// USON Auth Primary Button
class USONAuthButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool enabled;

  const USONAuthButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
  });

  @override
  State<USONAuthButton> createState() => _USONAuthButtonState();
}

class _USONAuthButtonState extends State<USONAuthButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.enabled && !widget.isLoading ? widget.onPressed : null,
        child: Container(
          height: USONAuthSpacing.inputHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: widget.enabled
                ? (_isHovered
                    ? USONAuthColors.primaryBlueDark
                    : USONAuthColors.primaryBlue)
                : USONAuthColors.mediumGray,
            borderRadius: BorderRadius.circular(USONAuthSpacing.buttonBorderRadius),
            boxShadow: _isHovered && widget.enabled
                ? [
                    BoxShadow(
                      color: USONAuthColors.primaryBlue.withValues(alpha: 64),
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
                            ? USONAuthColors.white
                            : USONAuthColors.darkGray,
                      ),
                    ),
                  )
                : Text(
                    widget.label,
                    style: USONAuthTypography.buttonText,
                  ),
          ),
        ),
      ),
    );
  }
}

/// USON Auth Secondary Link
class USONAuthLink extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const USONAuthLink({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  State<USONAuthLink> createState() => _USONAuthLinkState();
}

class _USONAuthLinkState extends State<USONAuthLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: Text(
          widget.text,
          style: USONAuthTypography.linkText.copyWith(
            decoration: _isHovered ? TextDecoration.underline : TextDecoration.none,
          ),
        ),
      ),
    );
  }
}

class _PasswordResetResult {
  final String email;
  final String destination;
  final String temporaryPassword;

  const _PasswordResetResult({
    required this.email,
    required this.destination,
    required this.temporaryPassword,
  });
}

/// USON Auth Screen - Login
class USONLoginScreen extends StatefulWidget {
  final VoidCallback? onSignUpPressed;
  final VoidCallback? onForgotPasswordPressed;

  const USONLoginScreen({
    super.key,
    this.onSignUpPressed,
    this.onForgotPasswordPressed,
  });

  @override
  State<USONLoginScreen> createState() => _USONLoginScreenState();
}

class _USONLoginScreenState extends State<USONLoginScreen> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _forgotPasswordController;
  bool _isLoading = false;
  final Map<String, bool> _fieldErrors = {'email': false, 'password': false};
  final Map<String, String?> _errorMessages = {'email': null, 'password': null};
  final DatabaseHelper _db = DatabaseHelper();
  final Map<String, String> _temporaryPasswords = {};

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _forgotPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _forgotPasswordController.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    setState(() {
      _fieldErrors['email'] = _emailController.text.isEmpty;
      _fieldErrors['password'] = _passwordController.text.isEmpty;

      if (_fieldErrors['email']!) {
        _errorMessages['email'] = 'Email is required';
      }
      if (_fieldErrors['password']!) {
        _errorMessages['password'] = 'Password is required';
      }
    });

    if (!_fieldErrors.containsValue(true)) {
      _submitLogin();
    }
  }

  String _generateTemporaryPassword() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    return List.generate(8, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  bool _isEmail(String value) {
    return value.contains('@');
  }

  Future<_PasswordResetResult?> _resetPasswordForIdentifier(String identifier) async {
    final normalized = identifier.trim();
    if (normalized.isEmpty) return null;

    final isEmail = _isEmail(normalized);
    Admin? admin;
    Customer? customer;
    ShopOwner? shopOwner;

    if (isEmail) {
      admin = await _db.getAdminByEmail(normalized);
      customer = await _db.getCustomerByEmail(normalized);
      shopOwner = await _db.getShopOwnerByEmail(normalized);
    } else {
      customer = await _db.getCustomerByPhone(normalized);
      shopOwner = await _db.getShopOwnerByPhone(normalized);
    }

    if (admin == null && customer == null && shopOwner == null) {
      if (normalized == 'admin@roadmark.com') {
        final tempPassword = _generateTemporaryPassword();
        final newAdmin = Admin(
          firstName: 'RoadMarkAdmin',
          lastName: 'System',
          email: normalized,
          password: tempPassword,
          role: 'super_admin',
          isActive: true,
        );
        final id = await _db.insertAdmin(newAdmin);
        newAdmin.id = id;
        _temporaryPasswords[normalized] = tempPassword;
        return _PasswordResetResult(
          email: normalized,
          destination: normalized,
          temporaryPassword: tempPassword,
        );
      }
      return null;
    }

    final tempPassword = _generateTemporaryPassword();

    if (admin != null) {
      admin.password = tempPassword;
      final rows = await _db.updateAdmin(admin);
      if (rows == 0) {
        throw Exception('Failed to update admin password');
      }
      _temporaryPasswords[admin.email] = tempPassword;
      return _PasswordResetResult(
        email: admin.email,
        destination: admin.email,
        temporaryPassword: tempPassword,
      );
    }

    if (customer != null) {
      customer.password = tempPassword;
      final rows = await _db.updateCustomer(customer);
      if (rows == 0) {
        throw Exception('Failed to update customer password');
      }
      _temporaryPasswords[customer.email] = tempPassword;
      return _PasswordResetResult(
        email: customer.email,
        destination: customer.email,
        temporaryPassword: tempPassword,
      );
    }

    if (shopOwner != null) {
      shopOwner.password = tempPassword;
      final rows = await _db.updateShopOwner(shopOwner);
      if (rows == 0) {
        throw Exception('Failed to update shop owner password');
      }
      _temporaryPasswords[shopOwner.email] = tempPassword;
      return _PasswordResetResult(
        email: shopOwner.email,
        destination: shopOwner.email,
        temporaryPassword: tempPassword,
      );
    }

    return null;
  }

  Future<void> _showForgotPasswordDialog() async {
    if (!mounted) return;
    _forgotPasswordController.clear();
    bool isSubmitting = false;
    String? errorText;

    final result = await showDialog<_PasswordResetResult>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Future<void> submit() async {
              if (isSubmitting) return;
              final value = _forgotPasswordController.text.trim();
              if (value.isEmpty) {
                setDialogState(() => errorText = 'This field is required');
                return;
              }
              setDialogState(() {
                isSubmitting = true;
                errorText = null;
              });
              _unfocusDialog(dialogContext);
              _PasswordResetResult? result;
              try {
                result = await _resetPasswordForIdentifier(value);
              } catch (_) {
                if (!dialogContext.mounted) return;
                setDialogState(() {
                  isSubmitting = false;
                  errorText = 'Failed to reset password. Try again.';
                });
                return;
              }
              if (!dialogContext.mounted) return;
              if (result == null) {
                setDialogState(() {
                  isSubmitting = false;
                  errorText = 'No account found for this identifier';
                });
                return;
              }
              if (!dialogContext.mounted) return;
              Navigator.of(dialogContext).pop(result);
            }

            return AlertDialog(
              title: const Text('Forgot Password'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Enter your email address or phone number.'),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _forgotPasswordController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => submit(),
                      decoration: InputDecoration(
                        labelText: 'Email or phone',
                        errorText: errorText,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: isSubmitting
                      ? null
                      : () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: isSubmitting ? null : submit,
                  child: isSubmitting
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Send'),
                ),
              ],
            );
          },
        );
      },
    );

    if (!mounted) return;
    if (result != null) {
      await _showResetSentDialog(result);
    }
  }

  Future<void> _showResetSentDialog(_PasswordResetResult result) async {
    if (!mounted) return;
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Password Reset'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Temporary password sent to ${result.destination}.'),
              const SizedBox(height: 12),
              const Text(
                'Temporary password:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SelectableText(result.temporaryPassword),
              const SizedBox(height: 8),
              const Text('Use it to sign in, then change your password.'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<String?> _showChangePasswordDialog() async {
    if (!mounted) return null;
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    String? errorText;
    bool isSubmitting = false;

    final result = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Change Password'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Please change your temporary password.'),
                  const SizedBox(height: 12),
                  TextField(
                    controller: newPasswordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'New password',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: confirmPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Confirm new password',
                      errorText: errorText,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: isSubmitting ? null : () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: isSubmitting
                      ? null
                      : () {
                          final newPassword = newPasswordController.text.trim();
                          final confirmPassword = confirmPasswordController.text.trim();
                          if (newPassword.isEmpty || confirmPassword.isEmpty) {
                            setDialogState(() => errorText = 'Please enter and confirm your password');
                            return;
                          }
                          if (newPassword.length < 6) {
                            setDialogState(() => errorText = 'Password must be at least 6 characters');
                            return;
                          }
                          if (newPassword != confirmPassword) {
                            setDialogState(() => errorText = 'Passwords do not match');
                            return;
                          }
                          setDialogState(() => isSubmitting = true);
                          Navigator.of(context).pop(newPassword);
                        },
                  child: isSubmitting
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Update'),
                ),
              ],
            );
          },
        );
      },
    );

    newPasswordController.dispose();
    confirmPasswordController.dispose();
    return result;
  }

  void _unfocusDialog(BuildContext dialogContext) {
    final focusScope = FocusScope.of(dialogContext);
    if (focusScope.hasFocus) {
      focusScope.unfocus();
    }
  }

  Future<bool> _promptPasswordChangeIfTemporary({
    required String email,
    required String currentPassword,
    required Future<void> Function(String newPassword) onUpdatePassword,
  }) async {
    final tempPassword = _temporaryPasswords[email];
    if (tempPassword == null || tempPassword != currentPassword) {
      return true;
    }

    final newPassword = await _showChangePasswordDialog();
    if (newPassword == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password change required to continue.')),
        );
      }
      return false;
    }

    await onUpdatePassword(newPassword);
    _temporaryPasswords.remove(email);
    return true;
  }

  void _submitLogin() async {
    setState(() => _isLoading = true);
    try {
      const masterEmail = 'admin@roadmark.com';
      const masterPassword = 'RoadMark@0618\$admin';
      final enteredIdentifier = _emailController.text.trim();
      final enteredPassword = _passwordController.text;
      final identifierIsEmail = _isEmail(enteredIdentifier);

      // Admin path: master credentials (auto-create if missing)
      if (identifierIsEmail &&
          enteredIdentifier == masterEmail &&
          enteredPassword == masterPassword) {
        Admin? existingAdmin = await _db.getAdminByEmail(masterEmail);
        final Admin admin = existingAdmin ?? Admin(
          firstName: 'RoadMarkAdmin',
          lastName: 'System',
          email: masterEmail,
          password: masterPassword,
          role: 'super_admin',
          isActive: true,
        );
        if (existingAdmin == null) {
          final id = await _db.insertAdmin(admin);
          admin.id = id;
        }
        await _db.updateAdminLastLogin(admin.id!);
        if (!mounted) return;
        final canContinue = await _promptPasswordChangeIfTemporary(
          email: admin.email,
          currentPassword: enteredPassword,
          onUpdatePassword: (newPassword) async {
            admin.password = newPassword;
            await _db.updateAdmin(admin);
          },
        );
        if (!mounted) return;
        if (!canContinue) {
          setState(() => _isLoading = false);
          return;
        }
        setState(() => _isLoading = false);
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => AdminDashboard(admin: admin)),
          (route) => false,
        );
        return;
      }

      // Admin path: existing admin records
      final admin = identifierIsEmail
          ? await _db.getAdminByEmail(enteredIdentifier)
          : null;
      if (admin != null) {
        if (admin.password != enteredPassword) {
          setState(() => _isLoading = false);
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Invalid email or password')),
          );
          return;
        }
        if (!admin.isActive) {
          setState(() => _isLoading = false);
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Admin account is deactivated')),
          );
          return;
        }
        await _db.updateAdminLastLogin(admin.id!);
        if (!mounted) return;
        final canContinue = await _promptPasswordChangeIfTemporary(
          email: admin.email,
          currentPassword: enteredPassword,
          onUpdatePassword: (newPassword) async {
            admin.password = newPassword;
            await _db.updateAdmin(admin);
          },
        );
        if (!mounted) return;
        if (!canContinue) {
          setState(() => _isLoading = false);
          return;
        }
        setState(() => _isLoading = false);
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => AdminDashboard(admin: admin)),
          (route) => false,
        );
        return;
      }

      // First, try to find customer
      final customer = identifierIsEmail
          ? await _db.getCustomerByEmail(enteredIdentifier)
          : await _db.getCustomerByPhone(enteredIdentifier);
      
      if (customer != null && customer.password == _passwordController.text) {
        // Customer login successful
        if (!mounted) return;
        final canContinue = await _promptPasswordChangeIfTemporary(
          email: customer.email,
          currentPassword: enteredPassword,
          onUpdatePassword: (newPassword) async {
            customer.password = newPassword;
            await _db.updateCustomer(customer);
          },
        );
        if (!mounted) return;
        if (!canContinue) {
          setState(() => _isLoading = false);
          return;
        }
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login successful!')),
        );
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => USONHomeDashboardScreen(
              userName: customer.firstName,
            ),
          ),
          (route) => false,
        );
        return;
      }
      
      // If not a customer, try shop owner
        final shopOwner = identifierIsEmail
          ? await _db.getShopOwnerByEmail(enteredIdentifier)
          : await _db.getShopOwnerByPhone(enteredIdentifier);
      
      if (shopOwner != null && shopOwner.password == _passwordController.text) {
        // Shop owner login successful
        if (!mounted) return;
        final canContinue = await _promptPasswordChangeIfTemporary(
          email: shopOwner.email,
          currentPassword: enteredPassword,
          onUpdatePassword: (newPassword) async {
            shopOwner.password = newPassword;
            await _db.updateShopOwner(shopOwner);
          },
        );
        if (!mounted) return;
        if (!canContinue) {
          setState(() => _isLoading = false);
          return;
        }
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login successful!')),
        );
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => const USONHomeScreen(),
          ),
          (route) => false,
        );
        return;
      }
      
      // Neither customer nor shop owner found, or password incorrect
      setState(() => _isLoading = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid email or password')),
      );
    } catch (e) {
      setState(() => _isLoading = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: USONAuthColors.lightGray,
      appBar: AppBar(
        backgroundColor: USONAuthColors.lightGray,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: USONAuthColors.charcoal),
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
              horizontal: isMobile ? 16.0 : USONAuthSpacing.containerPaddingSides,
              vertical: USONAuthSpacing.containerPaddingTop,
            ),
            child: Center(
              child: SizedBox(
                width: isMobile ? double.infinity : USONAuthSpacing.containerMaxWidth,
                child: FocusTraversalGroup(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// Logo/Brand
                      _buildLogo(),
                      SizedBox(height: USONAuthSpacing.headingMarginBottom),

                      /// Main Heading
                      Text(
                        'Login to your account',
                        style: USONAuthTypography.mainHeading,
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: USONAuthSpacing.headingMarginBottom),

                      /// Email Field
                      USONAuthFormField(
                        fieldModel: USONFormFieldModel(
                          label: 'Email Address',
                          hint: 'Enter your email',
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
                      SizedBox(height: USONAuthSpacing.formFieldMarginBottom),

                      /// Password Field
                      USONAuthFormField(
                        fieldModel: USONFormFieldModel(
                          label: 'Password',
                          hint: 'Enter Password',
                          prefixIcon: Icons.lock_outline_rounded,
                          isPassword: true,
                          controller: _passwordController,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _validateAndSubmit(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['password'] = false);
                          },
                        ),
                        showError: _fieldErrors['password'] ?? false,
                        errorMessage: _errorMessages['password'],
                      ),
                      SizedBox(height: USONAuthSpacing.primaryButtonMarginTop),

                      /// Sign In Button
                      USONAuthButton(
                        label: 'Sign in',
                        isLoading: _isLoading,
                        enabled: !_isLoading,
                        onPressed: _validateAndSubmit,
                      ),
                      SizedBox(height: USONAuthSpacing.secondaryActionsMarginTop),

                      /// Secondary Actions
                      Center(
                        child: USONAuthLink(
                          text: 'Forgot Password ?',
                          onPressed:
                              widget.onForgotPasswordPressed ?? _showForgotPasswordDialog,
                        ),
                      ),
                      SizedBox(height: 14.0),

                      /// Sign Up Link
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: "Don't have an account ? ",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: USONAuthColors.charcoal,
                            ),
                            children: [
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () {
                                    if (widget.onSignUpPressed != null) {
                                      widget.onSignUpPressed!();
                                    } else {
                                      // Default navigation when callback is not provided
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) => USONChoiceSelectionScreen(
                                            heading: 'Choice',
                                            choices: [
                                              USONChoice(id: 'shop_owner', label: 'Shop Owner'),
                                              USONChoice(id: 'customer', label: 'Customer'),
                                            ],
                                            buttonLabel: 'Done',
                                            singleSelection: true,
                                            disableButtonUntilSelection: true,
                                            onConfirm: (selected) {
                                              if (selected.contains('shop_owner')) {
                                                Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const USONShopOwnerSignUpScreen(),
                                                  ),
                                                );
                                              } else if (selected.contains('customer')) {
                                                Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                    builder: (context) => const USONSignUpScreen(),
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: Text(
                                    'Sign Up',
                                    style: USONAuthTypography.linkText,
                                  ),
                                ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: USONAuthSpacing.footerMarginTop),

                    /// Footer Links
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        USONAuthLink(
                          text: 'Terms',
                          onPressed: () {},
                        ),
                        Text(
                          ' | ',
                          style: USONAuthTypography.captionText,
                        ),
                        USONAuthLink(
                          text: 'Privacy',
                          onPressed: () {},
                        ),
                      ],
                    ),
                    SizedBox(height: 8.0),

                    /// Version
                    Text(
                      '0.0.1',
                      style: USONAuthTypography.captionText,
                    ),
                    SizedBox(height: USONAuthSpacing.containerPaddingBottom),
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

  Widget _buildLogo() {
    return Container(
      height: USONAuthSpacing.logoHeight,
      margin: EdgeInsets.only(bottom: USONAuthSpacing.logoMarginBottom),
      child: Center(
        child: Image.asset(
          'assets/logo.png', // Replace with your logo
          height: USONAuthSpacing.logoHeight,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: USONAuthSpacing.logoHeight,
              decoration: BoxDecoration(
                color: USONAuthColors.mediumGray.withValues(alpha: 51),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Icon(
                  Icons.business,
                  size: 50,
                  color: USONAuthColors.darkGray,
                ),
              ),
            );
          },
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
      title: 'USON Authentication',
      theme: ThemeData(
        primaryColor: USONAuthColors.primaryBlue,
        useMaterial3: true,
      ),
      home: Builder(
        builder: (context) => USONLoginScreen(
          onSignUpPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => USONChoiceSelectionScreen(
                  heading: 'Choice',
                  choices: [
                    USONChoice(id: 'shop_owner', label: 'Shop Owner'),
                    USONChoice(id: 'customer', label: 'Customer'),
                  ],
                  buttonLabel: 'Done',
                  singleSelection: true,
                  disableButtonUntilSelection: true,
                  onConfirm: (selected) {
                    if (selected.contains('shop_owner')) {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const USONShopOwnerSignUpScreen(),
                        ),
                      );
                    } else if (selected.contains('customer')) {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const USONSignUpScreen(),
                        ),
                      );
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}