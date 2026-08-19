import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'models/shop_owner.dart';
import 'models/database_helper.dart';
import 'sign_in.dart';
import 's_location_picker.dart';

/// USON Shop Owner Sign-Up Design System Colors
class USONShopSignUpColors {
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

/// USON Shop Owner Sign-Up Typography
class USONShopSignUpTypography {
  static const TextStyle fieldLabel = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: USONShopSignUpColors.charcoal,
  );

  static const TextStyle placeholder = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    color: USONShopSignUpColors.placeholderText,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16.5,
    fontWeight: FontWeight.w600,
    color: USONShopSignUpColors.white,
  );

  static const TextStyle errorText = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: USONShopSignUpColors.errorRed,
  );
}

/// USON Shop Owner Sign-Up Spacing Constants
class USONShopSignUpSpacing {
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
  static const double iconSize = 19.0;
  static const double borderRadius = 10.0;
  static const double buttonBorderRadius = 9.0;
}

/// USON Shop Owner Sign-Up Form Field Model
class USONShopSignUpFieldModel {
  final String label;
  final String hint;
  final IconData? prefixIcon;
  final bool isPassword;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;

  USONShopSignUpFieldModel({
    required this.label,
    required this.hint,
    this.prefixIcon,
    this.isPassword = false,
    required this.controller,
    this.validator,
    this.onChanged,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
  });
}

/// USON Shop Owner Sign-Up Form Field Widget
class USONShopSignUpFormField extends StatefulWidget {
  final USONShopSignUpFieldModel fieldModel;
  final bool showError;
  final String? errorMessage;

  const USONShopSignUpFormField({
    super.key,
    required this.fieldModel,
    this.showError = false,
    this.errorMessage,
  });

  @override
  State<USONShopSignUpFormField> createState() =>
      _USONShopSignUpFormFieldState();
}

class _USONShopSignUpFormFieldState extends State<USONShopSignUpFormField> {
  late bool _obscureText;
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.fieldModel.isPassword;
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
          widget.fieldModel.label,
          style: USONShopSignUpTypography.fieldLabel,
        ),
        SizedBox(height: USONShopSignUpSpacing.labelMarginBottom),

        /// Input Field Container
        Container(
          height: USONShopSignUpSpacing.inputHeight,
          decoration: BoxDecoration(
            color: _isFocused
                ? const Color(0xFFE0E0E0)
                : USONShopSignUpColors.inputGray,
            borderRadius: BorderRadius.circular(USONShopSignUpSpacing.borderRadius),
            border: Border.all(
              color: widget.showError
                  ? USONShopSignUpColors.errorRed
                  : Colors.transparent,
              width: 1,
            ),
          ),
          child: TextField(
            focusNode: _focusNode,
            controller: widget.fieldModel.controller,
            obscureText: _obscureText,
            onChanged: (value) {
              widget.fieldModel.onChanged?.call(value);
              setState(() {});
            },
            textInputAction: widget.fieldModel.textInputAction,
            onSubmitted: widget.fieldModel.onSubmitted,
            keyboardType: widget.fieldModel.keyboardType ?? TextInputType.text,
            decoration: InputDecoration(
              hintText: widget.fieldModel.hint,
              hintStyle: USONShopSignUpTypography.placeholder,
              border: InputBorder.none,
              prefixIcon: widget.fieldModel.prefixIcon != null
                  ? Icon(
                      widget.fieldModel.prefixIcon,
                      color: USONShopSignUpColors.iconGray,
                      size: USONShopSignUpSpacing.iconSize,
                    )
                  : null,
              prefixIconConstraints: const BoxConstraints(
                minWidth: 40,
                minHeight: 40,
              ),
              suffixIcon: widget.fieldModel.isPassword
                  ? GestureDetector(
                      onTap: () {
                        setState(() => _obscureText = !_obscureText);
                      },
                      child: Icon(
                        _obscureText
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        color: USONShopSignUpColors.iconGray,
                        size: USONShopSignUpSpacing.iconSize,
                      ),
                    )
                  : null,
              suffixIconConstraints: const BoxConstraints(
                minWidth: 40,
                minHeight: 40,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: USONShopSignUpSpacing.inputPadding,
                vertical: USONShopSignUpSpacing.inputPadding,
              ),
            ),
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w400,
              color: USONShopSignUpColors.charcoal,
            ),
          ),
        ),

        /// Error Message
        if (widget.showError && widget.errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Text(
              widget.errorMessage!,
              style: USONShopSignUpTypography.errorText,
            ),
          ),
      ],
    );
  }
}

/// USON Shop Owner Multi-Select Dropdown Field Widget
class USONShopSignUpMultiSelectField extends StatefulWidget {
  final String label;
  final String hint;
  final IconData? prefixIcon;
  final List<String> selectedValues;
  final List<String> options;
  final ValueChanged<List<String>> onChanged;
  final bool showError;
  final String? errorMessage;

  const USONShopSignUpMultiSelectField({
    super.key,
    required this.label,
    required this.hint,
    this.prefixIcon,
    required this.selectedValues,
    required this.options,
    required this.onChanged,
    this.showError = false,
    this.errorMessage,
  });

  @override
  State<USONShopSignUpMultiSelectField> createState() =>
      _USONShopSignUpMultiSelectFieldState();
}

class _USONShopSignUpMultiSelectFieldState
    extends State<USONShopSignUpMultiSelectField> {
  void _showMultiSelectDialog() async {
    final result = await showDialog<List<String>>(
      context: context,
      builder: (BuildContext context) {
        List<String> tempSelected = List.from(widget.selectedValues);
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                'Select ${widget.label}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: widget.options.map((option) {
                    final isSelected = tempSelected.contains(option);
                    return CheckboxListTile(
                      title: Text(
                        option,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      value: isSelected,
                      activeColor: USONShopSignUpColors.primaryBlue,
                      onChanged: (bool? checked) {
                        setState(() {
                          if (checked == true) {
                            tempSelected.add(option);
                          } else {
                            tempSelected.remove(option);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: USONShopSignUpColors.darkGray),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context, tempSelected),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: USONShopSignUpColors.primaryBlue,
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(color: USONShopSignUpColors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != null) {
      widget.onChanged(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayText = widget.selectedValues.isEmpty
        ? widget.hint
        : widget.selectedValues.join(', ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label
        Text(
          widget.label,
          style: USONShopSignUpTypography.fieldLabel,
        ),
        SizedBox(height: USONShopSignUpSpacing.labelMarginBottom),

        /// Multi-Select Field
        GestureDetector(
          onTap: _showMultiSelectDialog,
          child: Container(
            constraints: BoxConstraints(
              minHeight: USONShopSignUpSpacing.inputHeight,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: USONShopSignUpSpacing.inputPadding,
              vertical: USONShopSignUpSpacing.inputPadding,
            ),
            decoration: BoxDecoration(
              color: USONShopSignUpColors.inputGray,
              borderRadius:
                  BorderRadius.circular(USONShopSignUpSpacing.borderRadius),
              border: widget.showError
                  ? Border.all(color: USONShopSignUpColors.errorRed, width: 1.5)
                  : null,
            ),
            child: Row(
              children: [
                if (widget.prefixIcon != null) ...[
                  Icon(
                    widget.prefixIcon,
                    color: USONShopSignUpColors.iconGray,
                    size: USONShopSignUpSpacing.iconSize,
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Text(
                    displayText,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                      color: widget.selectedValues.isEmpty
                          ? USONShopSignUpColors.placeholderText
                          : USONShopSignUpColors.charcoal,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(
                  Icons.arrow_drop_down,
                  color: USONShopSignUpColors.iconGray,
                ),
              ],
            ),
          ),
        ),

        /// Error Message
        if (widget.showError && widget.errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Text(
              widget.errorMessage!,
              style: USONShopSignUpTypography.errorText,
            ),
          ),
      ],
    );
  }
}

/// USON Shop Owner File Upload Field Widget
class USONShopSignUpFileUploadField extends StatefulWidget {
  final String label;
  final File? selectedFile;
  final ValueChanged<File?> onFileSelected;
  final bool showError;
  final String? errorMessage;

  const USONShopSignUpFileUploadField({
    super.key,
    required this.label,
    this.selectedFile,
    required this.onFileSelected,
    this.showError = false,
    this.errorMessage,
  });

  @override
  State<USONShopSignUpFileUploadField> createState() =>
      _USONShopSignUpFileUploadFieldState();
}

class _USONShopSignUpFileUploadFieldState
    extends State<USONShopSignUpFileUploadField> {
  bool _isHovered = false;
  final ImagePicker _imagePicker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? image =
          await _imagePicker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        widget.onFileSelected(File(image.path));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error picking image: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label
        Text(
          widget.label,
          style: USONShopSignUpTypography.fieldLabel,
        ),
        SizedBox(height: USONShopSignUpSpacing.labelMarginBottom),

        /// File Upload Field
        MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: GestureDetector(
            onTap: _pickImage,
            child: Container(
              height: USONShopSignUpSpacing.inputHeight,
              decoration: BoxDecoration(
                color: _isHovered
                    ? const Color(0xFFE0E0E0)
                    : USONShopSignUpColors.inputGray,
                borderRadius: BorderRadius.circular(
                    USONShopSignUpSpacing.borderRadius),
                border: Border.all(
                  color: widget.showError
                      ? USONShopSignUpColors.errorRed
                      : Colors.transparent,
                  width: 1,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: USONShopSignUpSpacing.inputPadding,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.image_outlined,
                      color: USONShopSignUpColors.iconGray,
                      size: USONShopSignUpSpacing.iconSize,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.selectedFile != null
                            ? widget.selectedFile!.path.split('/').last
                            : 'Select your Logo / Photo',
                        style: widget.selectedFile != null
                            ? const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w400,
                                color: USONShopSignUpColors.charcoal,
                              )
                            : USONShopSignUpTypography.placeholder,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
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
              style: USONShopSignUpTypography.errorText,
            ),
          ),
      ],
    );
  }
}

/// USON Shop Owner Sign-Up Button
class USONShopSignUpButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool enabled;

  const USONShopSignUpButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
  });

  @override
  State<USONShopSignUpButton> createState() => _USONShopSignUpButtonState();
}

class _USONShopSignUpButtonState extends State<USONShopSignUpButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.enabled && !widget.isLoading ? widget.onPressed : null,
        child: Container(
          height: USONShopSignUpSpacing.inputHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: widget.enabled
                ? (_isHovered
                    ? USONShopSignUpColors.primaryBlueDark
                    : USONShopSignUpColors.primaryBlue)
                : USONShopSignUpColors.mediumGray,
            borderRadius: BorderRadius.circular(
                USONShopSignUpSpacing.buttonBorderRadius),
            boxShadow: _isHovered && widget.enabled
                ? [
                    BoxShadow(
                      color:
                          USONShopSignUpColors.primaryBlue.withValues(alpha: 64),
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
                            ? USONShopSignUpColors.white
                            : USONShopSignUpColors.darkGray,
                      ),
                    ),
                  )
                : Text(
                    widget.label,
                    style: USONShopSignUpTypography.buttonText,
                  ),
          ),
        ),
      ),
    );
  }
}

/// USON Shop Owner Sign-Up Screen
class USONShopOwnerSignUpScreen extends StatefulWidget {
  final VoidCallback? onSignUpSuccess;

  const USONShopOwnerSignUpScreen({
    super.key,
    this.onSignUpSuccess,
  });

  @override
  State<USONShopOwnerSignUpScreen> createState() =>
      _USONShopOwnerSignUpScreenState();
}

class _USONShopOwnerSignUpScreenState extends State<USONShopOwnerSignUpScreen> {
  late TextEditingController _shopNameController;
  List<String> _selectedVehicleCategories = [];
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  File? _selectedLogo;
  bool _isLoading = false;
  bool _locationEnabled = false;
  String _locationStatus = 'Location: Not enabled';
  double? _latitude;
  double? _longitude;
  
  final Map<String, bool> _fieldErrors = {
    'shopName': false,
    'vehicleCategory': false,
    'phone': false,
    'email': false,
    'password': false,
    'confirmPassword': false,
  };
  
  final Map<String, String?> _errorMessages = {
    'shopName': null,
    'vehicleCategory': null,
    'phone': null,
    'email': null,
    'password': null,
    'confirmPassword': null,
  };

  final List<String> _vehicleCategories = [
    'All',
    'Car',
    'Van',
    'Bus',
    'Bike/Motorcycle',
    'Three-Wheeler',
    'Lorry/Truck',
    'SUV',
    'Pickup/Double Cab',
    'Electric Vehicle (EV)',
    'Heavy Vehicle',
  ];

  @override
  void initState() {
    super.initState();
    _shopNameController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _shopNameController.dispose();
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
      _fieldErrors['shopName'] = _shopNameController.text.isEmpty;
      _fieldErrors['vehicleCategory'] = _selectedVehicleCategories.isEmpty;
      _fieldErrors['phone'] = _phoneController.text.isEmpty ||
          !_isValidPhone(_phoneController.text);
      _fieldErrors['email'] = _emailController.text.isEmpty ||
          !_isValidEmail(_emailController.text);
      _fieldErrors['password'] = _passwordController.text.isEmpty ||
          _passwordController.text.length < 6;
      _fieldErrors['confirmPassword'] =
          _confirmPasswordController.text != _passwordController.text;

      if (_fieldErrors['shopName']!) {
        _errorMessages['shopName'] = 'Shop name is required';
      }
      if (_fieldErrors['vehicleCategory']!) {
        _errorMessages['vehicleCategory'] = 'Please select at least one vehicle category';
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

  Future<void> _openLocationPicker() async {
    final initial = (_latitude != null && _longitude != null)
        ? ll.LatLng(_latitude!, _longitude!)
        : null;
    final selected = await Navigator.of(context).push<ll.LatLng>(
      MaterialPageRoute(
        builder: (_) => USONLocationPickerScreen(initialLocation: initial),
      ),
    );

    if (!mounted) return;
    if (selected == null) return;

    setState(() {
      _latitude = selected.latitude;
      _longitude = selected.longitude;
      _locationEnabled = true;
      _locationStatus =
          'Location: Selected (${selected.latitude.toStringAsFixed(4)}, ${selected.longitude.toStringAsFixed(4)})';
    });
  }

  Future<void> _submitSignUp() async {
    setState(() => _isLoading = true);

    try {
      // Create shop owner object
      final shopOwner = ShopOwner(
        shopName: _shopNameController.text,
        vehicleCategory: _selectedVehicleCategories.join(', '),
        phone: _phoneController.text,
        email: _emailController.text,
        password: _passwordController.text,
        logoPath: _selectedLogo?.path,
        profileImagePath: _selectedLogo?.path,
        latitude: _latitude,
        longitude: _longitude,
      );

      // Insert into database
      final databaseHelper = DatabaseHelper();
      await databaseHelper.insertShopOwner(shopOwner);

      setState(() => _isLoading = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Shop account created successfully!')),
        );
        // Prefer callback if provided by parent; otherwise, navigate to Sign In
        if (widget.onSignUpSuccess != null) {
          widget.onSignUpSuccess!.call();
        } else {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const USONLoginScreen(),
            ),
            (route) => false,
          );
        }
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
      backgroundColor: USONShopSignUpColors.lightGray,
      appBar: AppBar(
        backgroundColor: USONShopSignUpColors.lightGray,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: USONShopSignUpColors.charcoal),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal:
                  isMobile ? 16.0 : USONShopSignUpSpacing.containerPaddingSides,
              vertical: USONShopSignUpSpacing.containerPaddingTop,
            ),
            child: Center(
              child: SizedBox(
                width: isMobile
                    ? double.infinity
                    : USONShopSignUpSpacing.containerMaxWidth,
                child: FocusTraversalGroup(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// Profile Image
                      _buildProfileImage(),
                      SizedBox(
                          height: USONShopSignUpSpacing.profileImageMarginBottom),

                      /// Shop Name Field
                      USONShopSignUpFormField(
                        fieldModel: USONShopSignUpFieldModel(
                          label: 'Shop Name',
                          hint: 'Enter Shop Name',
                          prefixIcon: Icons.business_outlined,
                          controller: _shopNameController,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['shopName'] = false);
                          },
                        ),
                        showError: _fieldErrors['shopName'] ?? false,
                        errorMessage: _errorMessages['shopName'],
                      ),
                      SizedBox(height: USONShopSignUpSpacing.formFieldMarginBottom),

                      /// Vehicle Category Multi-Select
                      USONShopSignUpMultiSelectField(
                        label: 'Vehicle Category',
                        hint: 'Select Vehicle Categories',
                        prefixIcon: Icons.directions_car_outlined,
                        selectedValues: _selectedVehicleCategories,
                        options: _vehicleCategories,
                        onChanged: (values) {
                          setState(() {
                            _selectedVehicleCategories = values;
                            _fieldErrors['vehicleCategory'] = false;
                          });
                        },
                        showError: _fieldErrors['vehicleCategory'] ?? false,
                        errorMessage: _errorMessages['vehicleCategory'],
                      ),
                      SizedBox(height: USONShopSignUpSpacing.formFieldMarginBottom),

                      /// Phone Number Field
                      USONShopSignUpFormField(
                        fieldModel: USONShopSignUpFieldModel(
                          label: 'Phone No',
                          hint: 'Enter your Phone No',
                          prefixIcon: Icons.phone_outlined,
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['phone'] = false);
                          },
                        ),
                        showError: _fieldErrors['phone'] ?? false,
                        errorMessage: _errorMessages['phone'],
                      ),
                      SizedBox(height: USONShopSignUpSpacing.formFieldMarginBottom),

                      /// Email Field
                      USONShopSignUpFormField(
                        fieldModel: USONShopSignUpFieldModel(
                          label: 'Email',
                          hint: 'Enter email',
                          prefixIcon: Icons.mail_outline_rounded,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => FocusScope.of(context).nextFocus(),
                          onChanged: (_) {
                            setState(() => _fieldErrors['email'] = false);
                          },
                        ),
                        showError: _fieldErrors['email'] ?? false,
                        errorMessage: _errorMessages['email'],
                      ),
                      SizedBox(height: USONShopSignUpSpacing.formFieldMarginBottom),

                      /// Logo/Photo Upload Field
                      USONShopSignUpFileUploadField(
                        label: 'Shop Logo/Photo',
                        selectedFile: _selectedLogo,
                        onFileSelected: (file) {
                          setState(() => _selectedLogo = file);
                        },
                      ),
                      SizedBox(height: USONShopSignUpSpacing.formFieldMarginBottom),

                      /// Location Enable Field
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Shop Location',
                            style: USONShopSignUpTypography.fieldLabel,
                          ),
                          SizedBox(height: USONShopSignUpSpacing.labelMarginBottom),
                          Container(
                            height: USONShopSignUpSpacing.inputHeight,
                            decoration: BoxDecoration(
                              color: USONShopSignUpColors.inputGray,
                              borderRadius: BorderRadius.circular(USONShopSignUpSpacing.borderRadius),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: USONShopSignUpSpacing.inputPadding,
                                    ),
                                    child: Text(
                                      _locationStatus,
                                      style: const TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w400,
                                        color: USONShopSignUpColors.charcoal,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(right: USONShopSignUpSpacing.inputPadding),
                                  child: GestureDetector(
                                    onTap: _openLocationPicker,
                                    child: Icon(
                                      Icons.location_on_outlined,
                                      color: _locationEnabled
                                          ? USONShopSignUpColors.successGreen
                                          : USONShopSignUpColors.iconGray,
                                      size: USONShopSignUpSpacing.iconSize,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: USONShopSignUpSpacing.formFieldMarginBottom),

                      /// Password Field
                      USONShopSignUpFormField(
                        fieldModel: USONShopSignUpFieldModel(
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
                      SizedBox(height: USONShopSignUpSpacing.formFieldMarginBottom),

                      /// Confirm Password Field
                      USONShopSignUpFormField(
                        fieldModel: USONShopSignUpFieldModel(
                          label: 'Re Enter Password',
                          hint: 'Enter your password',
                          prefixIcon: Icons.lock_outline_rounded,
                          isPassword: true,
                          controller: _confirmPasswordController,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _validateAndSubmit(),
                          onChanged: (_) {
                            setState(() =>
                                _fieldErrors['confirmPassword'] = false);
                          },
                        ),
                        showError: _fieldErrors['confirmPassword'] ?? false,
                        errorMessage: _errorMessages['confirmPassword'],
                      ),
                      SizedBox(height: USONShopSignUpSpacing.primaryButtonMarginTop),

                      /// Sign Up Button
                      USONShopSignUpButton(
                        label: 'Sign up',
                        isLoading: _isLoading,
                        enabled: !_isLoading,
                        onPressed: _validateAndSubmit,
                      ),
                      SizedBox(
                          height: USONShopSignUpSpacing.containerPaddingBottom),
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
      width: USONShopSignUpSpacing.profileImageWidth,
      height: USONShopSignUpSpacing.profileImageHeight,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: USONShopSignUpColors.charcoal,
          width: 2.5,
        ),
        color: USONShopSignUpColors.lightGray,
      ),
      child: Image.asset(
        'assets/logo.png',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Icon(
              Icons.business,
              size: 60,
              color: USONShopSignUpColors.darkGray,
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
      title: 'USON Shop Owner Sign Up',
      theme: ThemeData(
        primaryColor: USONShopSignUpColors.primaryBlue,
        useMaterial3: true,
      ),
      home: const USONShopOwnerSignUpScreen(),
    );
  }
}