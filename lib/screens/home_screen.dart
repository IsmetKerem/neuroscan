import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/animated_background.dart';
import 'patient_form_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                // Logo / brand
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.accent, AppTheme.accent2],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.psychology, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'NeuroScan',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 22),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.healthy.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.healthy.withOpacity(0.4)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: AppTheme.healthy,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'AI Active',
                            style: TextStyle(
                              color: AppTheme.healthy,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Spacer(),

                // Hero text
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [AppTheme.textPrimary, AppTheme.accent],
                  ).createShader(bounds),
                  child: Text(
                    'Erken teşhis,\nnetlikle.',
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          fontSize: 44,
                          height: 1.05,
                          color: Colors.white,
                        ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'EEG sinyalleri ve klinik skorları çoklu-modal yapay zeka ile analiz ederek Alzheimer ve Parkinson hastalıklarını erken evrede tespit eder.',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 15, height: 1.5),
                ),

                const SizedBox(height: 36),

                // Feature pills
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    _Pill(icon: Icons.bolt_outlined, label: '14-kanal EEG'),
                    _Pill(icon: Icons.analytics_outlined, label: 'Multimodal Fusion'),
                    _Pill(icon: Icons.shield_outlined, label: 'Klinik Skor'),
                  ],
                ),

                const Spacer(flex: 2),

                // CTA button
                _PrimaryButton(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, a, __) => FadeTransition(
                          opacity: a,
                          child: const PatientFormScreen(),
                        ),
                        transitionDuration: const Duration(milliseconds: 350),
                      ),
                    );
                  },
                  label: 'Yeni Hasta Analizi',
                ),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    'v1.0 • DS004504 / DS004584',
                    style: TextStyle(color: AppTheme.textSecondary.withOpacity(0.6), fontSize: 11),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Pill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.surface.withOpacity(0.6),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppTheme.accent),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 12)),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final VoidCallback onTap;
  final String label;
  const _PrimaryButton({required this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [AppTheme.accent, AppTheme.accent2]),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppTheme.accent.withOpacity(0.4),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
