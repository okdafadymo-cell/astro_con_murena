import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../utils/zodiac_calculator.dart';

// Design system card and input styles
const List<Color> _kGradientPrimary = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];
const List<Color> _kGradientSecondary = [
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
];

String _zodiacSymbolFor(String signName) {
  const m = {
    'Aries': '♈', 'Taurus': '♉', 'Gemini': '♊', 'Cancer': '♋',
    'Leo': '♌', 'Virgo': '♍', 'Libra': '♎', 'Scorpio': '♏',
    'Sagittarius': '♐', 'Capricorn': '♑', 'Aquarius': '♒', 'Pisces': '♓',
  };
  return m[signName] ?? '✦';
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? _photoBase64;
  bool _isUploadingPhoto = false;
  final ImagePicker _picker = ImagePicker();

  final _fullNameController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  DateTime? _dob;
  String _zodiacSign = '';
  String _country = 'Italy';
  final _cityController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  String _phoneCode = '+39';

  final _jobTitleController = TextEditingController();
  final _companyController = TextEditingController();
  String _industry = 'Technology';
  final _workEmailController = TextEditingController();
  final _linkedinController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      if (Firebase.apps.isEmpty) return;
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      if (!mounted) return;
      if (doc.exists) {
        final data = doc.data();
        setState(() {
          _photoBase64 = data?['photoBase64'] as String?;
          _fullNameController.text = (data?['fullName'] as String?) ?? '';
          final dobStr = data?['dateOfBirth'] as String?;
          if (dobStr != null && dobStr.isNotEmpty) {
            _dateOfBirthController.text = dobStr;
            final parsed = _parseDateOfBirth(dobStr);
            if (parsed != null) {
              _dob = parsed;
              _zodiacSign = getZodiacSign(parsed);
            }
          }
          _cityController.text = (data?['city'] as String?) ?? '';
          _addressController.text = (data?['address'] as String?) ?? '';
          _phoneController.text = (data?['phone'] as String?) ?? '';
          final code = data?['phoneCode'] as String?;
          if (code != null) _phoneCode = code;
          _country = (data?['country'] as String?) ?? _country;
          _jobTitleController.text = (data?['jobTitle'] as String?) ?? '';
          _companyController.text = (data?['company'] as String?) ?? '';
          _industry = (data?['industry'] as String?) ?? _industry;
          _workEmailController.text = (data?['workEmail'] as String?) ?? '';
          _linkedinController.text = (data?['linkedin'] as String?) ?? '';
        });
      }
    } catch (e) {
      debugPrint('ProfilePage _loadUserData error: $e');
    }
  }

  DateTime? _parseDateOfBirth(String s) {
    if (s.isEmpty) return null;
    final iso = DateTime.tryParse(s);
    if (iso != null) return iso;
    final parts = s.split(RegExp(r'[/\-.]'));
    if (parts.length >= 3) {
      final day = int.tryParse(parts[0]);
      final month = int.tryParse(parts[1]);
      final year = int.tryParse(parts[2]);
      if (day != null && month != null && year != null) {
        return DateTime(year, month, day);
      }
    }
    return null;
  }

  Future<void> _uploadPhoto() async {
    try {
      setState(() => _isUploadingPhoto = true);

      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 300,
        maxHeight: 300,
        imageQuality: 70,
      );

      if (image == null) {
        setState(() => _isUploadingPhoto = false);
        return;
      }

      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        setState(() => _isUploadingPhoto = false);
        return;
      }

      final Uint8List imageBytes = await image.readAsBytes();
      final String base64Image = base64Encode(imageBytes);
      final String dataUrl = 'data:image/jpeg;base64,$base64Image';

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .set({'photoBase64': dataUrl}, SetOptions(merge: true));

      setState(() {
        _photoBase64 = dataUrl;
        _isUploadingPhoto = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Photo updated successfully ✨'),
            backgroundColor: Colors.purple,
          ),
        );
      }
    } catch (e) {
      setState(() => _isUploadingPhoto = false);
      debugPrint('UPLOAD ERROR: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _dateOfBirthController.dispose();
    _cityController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _jobTitleController.dispose();
    _companyController.dispose();
    _workEmailController.dispose();
    _linkedinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F5),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: ShaderMask(
            shaderCallback: (bounds) =>
                const LinearGradient(colors: _kGradientSecondary)
                    .createShader(bounds),
            child: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          ),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: ShaderMask(
          shaderCallback: (bounds) =>
              const LinearGradient(colors: _kGradientPrimary).createShader(bounds),
          child: const Text(
            'Profile',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF5F5FA),
              Color(0xFFEAEAF5),
              Color(0xFFF0EDF8),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _DesignCard(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _uploadPhoto,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 124,
                            height: 124,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF9B59B6),
                                  Color(0xFF3498DB),
                                  Color(0xFF1ABC9C),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF9B59B6)
                                      .withValues(alpha: 0.4),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: _photoBase64 != null
                                    ? ClipOval(
                                        child: Image.memory(
                                          base64Decode(
                                              _photoBase64!.split(',').last),
                                          fit: BoxFit.cover,
                                          width: 120,
                                          height: 120,
                                          errorBuilder: (context, error, stackTrace) =>
                                              Icon(
                                            Icons.person,
                                            size: 60,
                                            color: Colors.grey.shade400,
                                          ),
                                        ),
                                      )
                                    : Icon(
                                        Icons.person,
                                        size: 60,
                                        color: Colors.grey.shade400,
                                      ),
                              ),
                            ),
                          ),
                          if (_isUploadingPhoto)
                            Positioned.fill(
                              child: Container(
                                margin: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.black.withValues(alpha: 0.4),
                                ),
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: _kGradientSecondary,
                                ),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF9B59B6)
                                        .withValues(alpha: 0.5),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (user?.email != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        user!.email!,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _DesignCard(child: _personalInfoSection(context)),
              const SizedBox(height: 16),
              _DesignCard(child: _workInfoSection()),
              const SizedBox(height: 16),
              _DesignCard(child: _paymentHistorySection()),
              const SizedBox(height: 24),
              SizedBox(
                height: 54,
                child: GestureDetector(
                  onTap: _saveProfile,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: _kGradientPrimary,
                        stops: [0.0, 0.35, 0.7, 1.0],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF9B59B6).withValues(alpha: 0.45),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'Save Profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _personalInfoSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Personal Information', '👤'),
        _wrapInput(
          TextField(
            controller: _fullNameController,
            decoration: _inputDecoration('Full Name'),
            style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () async {
            final now = DateTime.now();
            final picked = await showDatePicker(
              context: context,
              initialDate: _dob ?? DateTime(now.year - 25),
              firstDate: DateTime(1900),
              lastDate: now,
            );
            if (picked != null) {
              setState(() {
                _dob = picked;
                _zodiacSign = getZodiacSign(picked);
                _dateOfBirthController.text =
                    '${picked.day}/${picked.month}/${picked.year}';
              });
            }
          },
          child: _wrapInput(
            InputDecorator(
              decoration: _inputDecoration('Date of Birth'),
              child: Text(
                _dob == null
                    ? 'DD/MM/YYYY'
                    : '${_dob!.day}/${_dob!.month}/${_dob!.year}',
                style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _wrapInput(
          InputDecorator(
            decoration: _inputDecoration('Zodiac Sign'),
            child: Text(
              _zodiacSign.isEmpty
                  ? '-'
                  : '${_zodiacSymbolFor(_zodiacSign)} $_zodiacSign',
              style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _wrapInput(
                InputDecorator(
                  decoration: _inputDecoration('Country'),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _country,
                      isExpanded: true,
                      dropdownColor: Colors.white,
                      items: const [
                        DropdownMenuItem(value: 'Italy', child: Text('🇮🇹 Italy')),
                        DropdownMenuItem(value: 'USA', child: Text('🇺🇸 USA')),
                        DropdownMenuItem(value: 'Spain', child: Text('🇪🇸 Spain')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _country = v);
                      },
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _wrapInput(
                TextField(
                  controller: _cityController,
                  decoration: _inputDecoration('City'),
                  style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _wrapInput(
          TextField(
            controller: _addressController,
            maxLines: 3,
            maxLength: 200,
            decoration: _inputDecoration('Address'),
            style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            SizedBox(
              width: 90,
              child: _wrapInput(
                InputDecorator(
                  decoration: _inputDecoration('Code'),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _phoneCode,
                      isExpanded: true,
                      dropdownColor: Colors.white,
                      items: const [
                        DropdownMenuItem(value: '+39', child: Text('+39')),
                        DropdownMenuItem(value: '+1', child: Text('+1')),
                        DropdownMenuItem(value: '+34', child: Text('+34')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _phoneCode = v);
                      },
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _wrapInput(
                TextField(
                  controller: _phoneController,
                  decoration: _inputDecoration('Phone Number'),
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _workInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Work Information', '💼'),
        _wrapInput(
          TextField(
            controller: _jobTitleController,
            decoration: _inputDecoration('Job Title'),
            style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
          ),
        ),
        const SizedBox(height: 12),
        _wrapInput(
          TextField(
            controller: _companyController,
            decoration: _inputDecoration('Company/Organization'),
            style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
          ),
        ),
        const SizedBox(height: 12),
        _wrapInput(
          InputDecorator(
            decoration: _inputDecoration('Industry'),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _industry,
                isExpanded: true,
                dropdownColor: Colors.white,
                items: const [
                  DropdownMenuItem(value: 'Technology', child: Text('Technology')),
                  DropdownMenuItem(value: 'Healthcare', child: Text('Healthcare')),
                  DropdownMenuItem(value: 'Education', child: Text('Education')),
                  DropdownMenuItem(value: 'Finance', child: Text('Finance')),
                  DropdownMenuItem(value: 'Arts', child: Text('Arts')),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _industry = v);
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _wrapInput(
          TextField(
            controller: _workEmailController,
            decoration: _inputDecoration('Work Email'),
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
          ),
        ),
        const SizedBox(height: 12),
        _wrapInput(
          TextField(
            controller: _linkedinController,
            decoration: _inputDecoration('LinkedIn Profile URL (optional)'),
            style: const TextStyle(color: Color(0xFF2C2C4E), fontSize: 15),
          ),
        ),
      ],
    );
  }

  Widget _paymentHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Payment History', '💳'),
        Row(
          children: [
            ShaderMask(
              shaderCallback: (bounds) =>
                  const LinearGradient(colors: _kGradientSecondary)
                      .createShader(bounds),
              child: const Icon(Icons.credit_card, size: 28),
            ),
            const SizedBox(width: 12),
            Text(
              'No payments yet',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _saveProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'fullName': _fullNameController.text,
      'dateOfBirth': _dateOfBirthController.text,
      'photoBase64': _photoBase64,
      'updatedAt': DateTime.now().toIso8601String(),
      'country': _country,
      'city': _cityController.text,
      'address': _addressController.text,
      'phone': _phoneController.text,
      'phoneCode': _phoneCode,
      'jobTitle': _jobTitleController.text,
      'company': _companyController.text,
      'industry': _industry,
      'workEmail': _workEmailController.text,
      'linkedin': _linkedinController.text,
    }, SetOptions(merge: true));

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved ✨')),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 13),
      filled: true,
      fillColor: Colors.transparent,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: const Color(0xFF9B59B6).withValues(alpha: 0.5),
          width: 1.5,
        ),
      ),
    );
  }

  Widget _wrapInput(Widget child) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0xFFF8F8FC),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(3, 4),
          ),
          const BoxShadow(
            color: Colors.white,
            blurRadius: 6,
            offset: Offset(-2, -2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String title, String emoji) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                const LinearGradient(colors: _kGradientSecondary)
                    .createShader(bounds),
            child: Text(emoji, style: const TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ShaderMask(
              shaderCallback: (bounds) =>
                  const LinearGradient(colors: _kGradientPrimary)
                      .createShader(bounds),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DesignCard extends StatelessWidget {
  const _DesignCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 30,
            spreadRadius: 2,
            offset: const Offset(12, 16),
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.95),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(-8, -8),
          ),
          BoxShadow(
            color: const Color(0xFF9B59B6).withValues(alpha: 0.08),
            blurRadius: 40,
            spreadRadius: 5,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.9),
          width: 1.5,
        ),
      ),
      child: child,
    );
  }
}
