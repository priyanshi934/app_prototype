import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../widgets/onboarding_scaffold.dart';
import '../../widgets/valkryia_input.dart';
import 'onboarding_controller.dart';

class Step1PersonalInfo extends StatefulWidget {
  const Step1PersonalInfo({super.key});

  @override
  State<Step1PersonalInfo> createState() => _Step1PersonalInfoState();
}

class _Step1PersonalInfoState extends State<Step1PersonalInfo> {
  late final TextEditingController _nameController;
  late final TextEditingController _heightController;
  late final TextEditingController _weightController;
  late final TextEditingController _dobController;
  DateTime? _dob;

  @override
  void initState() {
    super.initState();
    final data = context.read<OnboardingController>().data;
    _nameController = TextEditingController(text: data.fullName);
    _heightController = TextEditingController(text: data.heightCm);
    _weightController = TextEditingController(text: data.weightKg);
    _dob = data.dateOfBirth;
    _dobController = TextEditingController(
      text: _dob != null ? DateFormat('dd MMM yyyy').format(_dob!) : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dob ?? DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dob = picked;
        _dobController.text = DateFormat('dd MMM yyyy').format(picked);
      });
    }
  }

  void _saveAndContinue() {
    final controller = context.read<OnboardingController>();
    controller.patch((d) {
      d.fullName = _nameController.text.trim();
      d.dateOfBirth = _dob;
      d.heightCm = _heightController.text.trim();
      d.weightKg = _weightController.text.trim();
    });
    context.go('/onboarding/2');
  }

  bool get _isValid =>
      _nameController.text.trim().isNotEmpty &&
      _dob != null &&
      _heightController.text.trim().isNotEmpty &&
      _weightController.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      step: 1,
      heading: 'Tell Us About You',
      continueEnabled: _isValid,
      onContinue: _saveAndContinue,
      child: Column(
        children: [
          ValkryiaInput(
            label: 'Full Name',
            controller: _nameController,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: AppTheme.itemSpacing),
          ValkryiaInput(
            label: 'Date of Birth',
            controller: _dobController,
            readOnly: true,
            onTap: _pickDob,
            suffix: const Icon(Icons.calendar_today_outlined, size: 20),
          ),
          const SizedBox(height: AppTheme.itemSpacing),
          Row(
            children: [
              Expanded(
                child: ValkryiaInput(
                  label: 'Height (cm)',
                  controller: _heightController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ValkryiaInput(
                  label: 'Weight (kg)',
                  controller: _weightController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
