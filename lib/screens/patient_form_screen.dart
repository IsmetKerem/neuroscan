import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../theme.dart';
import '../widgets/animated_background.dart';
import '../services/api_service.dart';
import 'result_screen.dart';

class PatientFormScreen extends StatefulWidget {
  const PatientFormScreen({super.key});

  @override
  State<PatientFormScreen> createState() => _PatientFormScreenState();
}

class _PatientFormScreenState extends State<PatientFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Default değerler — demo için kolaylık
  final _age = TextEditingController(text: '68');
  int _sex = 1; // 0=F, 1=M
  final _moca = TextEditingController(text: '22');
  final _mmse = TextEditingController(text: '24');
  final _updrs = TextEditingController(text: '12');
  final _alpha = TextEditingController(text: '0.4');
  final _beta = TextEditingController(text: '0.3');
  final _theta = TextEditingController(text: '1.0');
  final _delta = TextEditingController(text: '0.8');
  final _gamma = TextEditingController(text: '0.2');

  File? _eegImage;
  bool _loading = false;

  @override
  void dispose() {
    for (final c in [_age, _moca, _mmse, _updrs, _alpha, _beta, _theta, _delta, _gamma]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, maxWidth: 1024);
    if (picked != null) {
      setState(() => _eegImage = File(picked.path));
    }
  }

  Future<void> _runAnalysis() async {
    if (!_formKey.currentState!.validate()) return;
    if (_eegImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: AppTheme.alzheimer,
          content: Text('EEG görseli yüklemelisiniz'),
        ),
      );
      return;
    }

    setState(() => _loading = true);
    try {
      final result = await ApiService.predict(
        eegImage: _eegImage!,
        age: double.parse(_age.text),
        sex: _sex,
        moca: double.parse(_moca.text),
        mmse: double.parse(_mmse.text),
        updrs: double.parse(_updrs.text),
        alpha: double.parse(_alpha.text),
        beta: double.parse(_beta.text),
        theta: double.parse(_theta.text),
        delta: double.parse(_delta.text),
        gamma: double.parse(_gamma.text),
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, a, __) => FadeTransition(
            opacity: a,
            child: ResultScreen(result: result, eegImage: _eegImage!),
          ),
          transitionDuration: const Duration(milliseconds: 400),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppTheme.alzheimer,
          content: Text('Hata: $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: SafeArea(
          child: Column(
            children: [
              // App bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, color: AppTheme.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text('Hasta Verileri', style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _section('Demografik', Icons.person_outline),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _numField(_age, 'Yaş', 'years')),
                            const SizedBox(width: 12),
                            Expanded(child: _sexSelector()),
                          ],
                        ),
                        const SizedBox(height: 24),

                        _section('Klinik Skorlar', Icons.assessment_outlined),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _numField(_moca, 'MoCA', '0–30')),
                            const SizedBox(width: 12),
                            Expanded(child: _numField(_mmse, 'MMSE', '0–30')),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _numField(_updrs, 'UPDRS', 'motor score'),
                        const SizedBox(height: 24),

                        _section('Frekans Bantları (Bant Gücü)', Icons.graphic_eq),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _numField(_alpha, 'Alpha', '8-13 Hz')),
                            const SizedBox(width: 12),
                            Expanded(child: _numField(_beta, 'Beta', '13-30 Hz')),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _numField(_theta, 'Theta', '4-8 Hz')),
                            const SizedBox(width: 12),
                            Expanded(child: _numField(_delta, 'Delta', '0.5-4 Hz')),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _numField(_gamma, 'Gamma', '>30 Hz'),
                        const SizedBox(height: 24),

                        _section('EEG Görseli', Icons.image_outlined),
                        const SizedBox(height: 12),
                        _imageSlot(),
                        const SizedBox(height: 32),

                        _runButton(),
                        const SizedBox(height: 16),
                      ],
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

  Widget _section(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.accent.withOpacity(0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: AppTheme.accent),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _numField(TextEditingController c, String label, String hint) {
    return TextFormField(
      controller: c,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w500),
      decoration: InputDecoration(labelText: label, hintText: hint),
      validator: (v) {
        if (v == null || v.isEmpty) return 'Boş bırakma';
        if (double.tryParse(v) == null) return 'Geçersiz';
        return null;
      },
    );
  }

  Widget _sexSelector() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          _sexOption('K', 0, Icons.female),
          _sexOption('E', 1, Icons.male),
        ],
      ),
    );
  }

  Widget _sexOption(String label, int val, IconData icon) {
    final selected = _sex == val;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _sex = val),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            gradient: selected
                ? const LinearGradient(colors: [AppTheme.accent, AppTheme.accent2])
                : null,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: selected ? Colors.white : AppTheme.textSecondary),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : AppTheme.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imageSlot() {
    return Container(
      height: 180,
      decoration: AppTheme.glassCard(glow: AppTheme.accent),
      child: _eegImage == null
          ? Row(
              children: [
                Expanded(child: _imageBtn(Icons.photo_library_outlined, 'Galeri', () => _pickImage(ImageSource.gallery))),
                Container(width: 1, color: AppTheme.border),
                Expanded(child: _imageBtn(Icons.camera_alt_outlined, 'Kamera', () => _pickImage(ImageSource.camera))),
              ],
            )
          : Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.file(_eegImage!, fit: BoxFit.cover),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => setState(() => _eegImage = null),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close, color: Colors.white, size: 18),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _imageBtn(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppTheme.accent, size: 28),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: AppTheme.textPrimary)),
        ],
      ),
    );
  }

  Widget _runButton() {
    return GestureDetector(
      onTap: _loading ? null : _runAnalysis,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _loading
                ? [AppTheme.surface, AppTheme.surfaceLight]
                : [AppTheme.accent, AppTheme.accent2],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: _loading
              ? null
              : [
                  BoxShadow(
                    color: AppTheme.accent.withOpacity(0.4),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
        ),
        child: Center(
          child: _loading
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.accent),
                    ),
                    SizedBox(width: 12),
                    Text('Analiz ediliyor…', style: TextStyle(color: AppTheme.textPrimary)),
                  ],
                )
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Analizi Başlat',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
