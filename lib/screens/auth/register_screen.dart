// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import '../../theme/app_colors.dart';
// import '../../services/auth_service.dart';
// import '../../services/theme_provider.dart';
// import '../dashboard/dashboard_screen.dart';

// class RegisterScreen extends StatefulWidget {
//   final ThemeProvider themeProvider;

//   const RegisterScreen({super.key, required this.themeProvider});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameCtrl = TextEditingController();
//   final _emailCtrl = TextEditingController();
//   final _passwordCtrl = TextEditingController();
//   final _confirmCtrl = TextEditingController();
//   final _auth = AuthService();

//   bool _loading = false;
//   bool _obscurePassword = true;
//   bool _obscureConfirm = true;

//   @override
//   void dispose() {
//     _nameCtrl.dispose();
//     _emailCtrl.dispose();
//     _passwordCtrl.dispose();
//     _confirmCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _register() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _loading = true);

//     try {
//       await _auth.register(
//         email: _emailCtrl.text,
//         password: _passwordCtrl.text,
//       );
//       await _auth.updateDisplayName(_nameCtrl.text);
//       if (!mounted) return;

//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (_) => DashboardScreen(themeProvider: widget.themeProvider),
//         ),
//         (route) => false,
//       );
//     } on FirebaseAuthException catch (e) {
//       if (!mounted) return;
//       _showError(AuthService.getErrorMessage(e));
//     } catch (e) {
//       if (!mounted) return;
//       _showError('An unexpected error occurred.');
//     } finally {
//       if (mounted) setState(() => _loading = false);
//     }
//   }

//   void _showError(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(msg),
//         backgroundColor: AppColors.danger,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 28),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 20),

//               // ── Back Button ──
//               IconButton(
//                 onPressed: () => Navigator.pop(context),
//                 icon: const Icon(Icons.arrow_back, size: 20),
//                 style: IconButton.styleFrom(
//                   backgroundColor: AppColors.background,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 24),

//               // ── Header ──
//               Center(
//                 child: Container(
//                   width: 76,
//                   height: 76,
//                   decoration: BoxDecoration(
//                     gradient: AppColors.accentGradient,
//                     borderRadius: BorderRadius.circular(22),
//                     boxShadow: [
//                       BoxShadow(
//                         color: AppColors.accent.withValues(alpha: 0.3),
//                         blurRadius: 20,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: const Icon(
//                     Icons.person_add_outlined,
//                     size: 36,
//                     color: Colors.white,
//                   ),
//                 ),
//               ).animate().scale(
//                     begin: const Offset(0.8, 0.8),
//                     end: const Offset(1.0, 1.0),
//                     duration: 500.ms,
//                     curve: Curves.easeOutBack,
//                   ),

//               const SizedBox(height: 28),

//               Center(
//                 child: Text(
//                   'Create Account',
//                   style: Theme.of(context).textTheme.displayMedium,
//                 ),
//               ).animate(delay: 100.ms).fadeIn(duration: 400.ms),

//               const SizedBox(height: 8),

//               Center(
//                 child: Text(
//                   'Start monitoring your incubator today',
//                   style: Theme.of(context).textTheme.bodyMedium,
//                 ),
//               ).animate(delay: 200.ms).fadeIn(duration: 400.ms),

//               const SizedBox(height: 40),

//               // ── Form ──
//               Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     TextFormField(
//                       controller: _nameCtrl,
//                       textInputAction: TextInputAction.next,
//                       textCapitalization: TextCapitalization.words,
//                       decoration: const InputDecoration(
//                         labelText: 'Full Name',
//                         hintText: 'John Banda',
//                         prefixIcon:
//                             Icon(Icons.person_outline, color: AppColors.textHint),
//                       ),
//                       validator: (v) {
//                         if (v == null || v.trim().isEmpty) {
//                           return 'Name is required';
//                         }
//                         return null;
//                       },
//                     ).animate(delay: 300.ms).fadeIn(duration: 400.ms).slideX(
//                           begin: -0.1,
//                           end: 0,
//                         ),

//                     const SizedBox(height: 18),

//                     TextFormField(
//                       controller: _emailCtrl,
//                       keyboardType: TextInputType.emailAddress,
//                       textInputAction: TextInputAction.next,
//                       decoration: const InputDecoration(
//                         labelText: 'Email',
//                         hintText: 'you@example.com',
//                         prefixIcon:
//                             Icon(Icons.email_outlined, color: AppColors.textHint),
//                       ),
//                       validator: (v) {
//                         if (v == null || v.trim().isEmpty) {
//                           return 'Email is required';
//                         }
//                         if (!RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$')
//                             .hasMatch(v.trim())) {
//                           return 'Enter a valid email';
//                         }
//                         return null;
//                       },
//                     ).animate(delay: 400.ms).fadeIn(duration: 400.ms).slideX(
//                           begin: -0.1,
//                           end: 0,
//                         ),

//                     const SizedBox(height: 18),

//                     TextFormField(
//                       controller: _passwordCtrl,
//                       obscureText: _obscurePassword,
//                       textInputAction: TextInputAction.next,
//                       decoration: InputDecoration(
//                         labelText: 'Password',
//                         hintText: '••••••••',
//                         prefixIcon: const Icon(Icons.lock_outline,
//                             color: AppColors.textHint),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             _obscurePassword
//                                 ? Icons.visibility_off_outlined
//                                 : Icons.visibility_outlined,
//                             color: AppColors.textHint,
//                           ),
//                           onPressed: () => setState(
//                               () => _obscurePassword = !_obscurePassword),
//                         ),
//                       ),
//                       validator: (v) {
//                         if (v == null || v.isEmpty) {
//                           return 'Password is required';
//                         }
//                         if (v.length < 6) {
//                           return 'Minimum 6 characters';
//                         }
//                         return null;
//                       },
//                     ).animate(delay: 500.ms).fadeIn(duration: 400.ms).slideX(
//                           begin: -0.1,
//                           end: 0,
//                         ),

//                     const SizedBox(height: 18),

//                     TextFormField(
//                       controller: _confirmCtrl,
//                       obscureText: _obscureConfirm,
//                       textInputAction: TextInputAction.done,
//                       decoration: InputDecoration(
//                         labelText: 'Confirm Password',
//                         hintText: '••••••••',
//                         prefixIcon: const Icon(Icons.lock_outline,
//                             color: AppColors.textHint),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             _obscureConfirm
//                                 ? Icons.visibility_off_outlined
//                                 : Icons.visibility_outlined,
//                             color: AppColors.textHint,
//                           ),
//                           onPressed: () => setState(
//                               () => _obscureConfirm = !_obscureConfirm),
//                         ),
//                       ),
//                       validator: (v) {
//                         if (v == null || v.isEmpty) {
//                           return 'Please confirm your password';
//                         }
//                         if (v != _passwordCtrl.text) {
//                           return 'Passwords do not match';
//                         }
//                         return null;
//                       },
//                       onFieldSubmitted: (_) => _register(),
//                     ).animate(delay: 600.ms).fadeIn(duration: 400.ms).slideX(
//                           begin: -0.1,
//                           end: 0,
//                         ),

//                     const SizedBox(height: 32),

//                     // ── Register Button ──
//                     SizedBox(
//                       width: double.infinity,
//                       height: 56,
//                       child: ElevatedButton(
//                         onPressed: _loading ? null : _register,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.primary,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                         ),
//                         child: _loading
//                             ? const SizedBox(
//                                 width: 24,
//                                 height: 24,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2.5,
//                                   valueColor:
//                                       AlwaysStoppedAnimation(Colors.white),
//                                 ),
//                               )
//                             : const Text(
//                                 'Create Account',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                       ),
//                     ).animate(delay: 700.ms).fadeIn(duration: 400.ms).slideY(
//                           begin: 0.2,
//                           end: 0,
//                         ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 28),

//               // ── Login Link ──
//               Center(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'Already have an account? ',
//                       style: Theme.of(context).textTheme.bodyMedium,
//                     ),
//                     GestureDetector(
//                       onTap: () => Navigator.pop(context),
//                       child: Text(
//                         'Sign In',
//                         style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                               color: AppColors.primary,
//                               fontWeight: FontWeight.w600,
//                             ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ).animate(delay: 800.ms).fadeIn(duration: 400.ms),

//               const SizedBox(height: 40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../services/auth_service.dart';
import '../../services/theme_provider.dart';
import '../dashboard/dashboard_screen.dart';

class RegisterScreen extends StatefulWidget {
  final ThemeProvider themeProvider;

  const RegisterScreen({super.key, required this.themeProvider});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  final _auth = AuthService();

  bool _loading = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  late AnimationController _shakeController;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      HapticFeedback.mediumImpact();
      _shakeController.forward(from: 0);
      return;
    }

    setState(() => _loading = true);
    HapticFeedback.lightImpact();

    try {
      await _auth.register(
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
      await _auth.updateDisplayName(_nameCtrl.text);
      if (!mounted) return;
      HapticFeedback.heavyImpact();

      Navigator.pushAndRemoveUntil(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) =>
              DashboardScreen(themeProvider: widget.themeProvider),
          transitionsBuilder: (_, anim, __, child) => FadeTransition(
            opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
            child: child,
          ),
          transitionDuration: const Duration(milliseconds: 400),
        ),
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      _shakeController.forward(from: 0);
      _showError(AuthService.getErrorMessage(e));
    } catch (e) {
      if (!mounted) return;
      _showError('An unexpected error occurred.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline_rounded,
                color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(child: Text(msg)),
          ],
        ),
        backgroundColor: AppColors.danger,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        systemNavigationBarColor:
            isDark ? AppColors.darkBackground : Colors.white,
        systemNavigationBarIconBrightness:
            isDark ? Brightness.light : Brightness.dark,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
        body: Stack(
          children: [
            // ── Background decorations ──
            Positioned(
              top: -size.width * 0.35,
              right: -size.width * 0.25,
              child: Container(
                width: size.width * 0.7,
                height: size.width * 0.7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: isDark ? 0.08 : 0.06),
                      AppColors.primary.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -size.width * 0.3,
              left: -size.width * 0.2,
              child: Container(
                width: size.width * 0.6,
                height: size.width * 0.6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.accent.withValues(alpha: isDark ? 0.06 : 0.04),
                      AppColors.accent.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),

            // ── Main content ──
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: size.height -
                        MediaQuery.of(context).padding.top -
                        MediaQuery.of(context).padding.bottom,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: bottomInset > 0 ? 10 : 20),
                      
                      // ── Back Button ──
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.arrow_back_rounded, 
                            color: isDark ? Colors.white : AppColors.textPrimary,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: isDark 
                                ? AppColors.darkCardBg 
                                : AppColors.background,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ).animate().fadeIn(duration: 400.ms),

                      const SizedBox(height: 20),

                      // ── Header ──
                      _buildHeader(isDark),

                      SizedBox(height: bottomInset > 0 ? 20 : 34),

                      // ── Form Card ──
                      AnimatedBuilder(
                        animation: _shakeController,
                        builder: (context, child) {
                          final shake = _shakeController.isAnimating
                              ? (4 *
                                  (0.5 - (_shakeController.value - 0.5).abs()) *
                                  (_shakeController.value < 0.25
                                      ? 1
                                      : _shakeController.value < 0.5
                                          ? -1
                                          : _shakeController.value < 0.75
                                              ? 1
                                              : -1))
                              : 0.0;
                          return Transform.translate(
                            offset: Offset(shake * 8, 0),
                            child: child,
                          );
                        },
                        child: _buildFormCard(isDark),
                      ),

                      const SizedBox(height: 28),

                      // ── Login link ──
                      _buildLoginLink(isDark),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Column(
      children: [
        Text(
          'Create Account',
          style: GoogleFonts.inter(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            letterSpacing: -0.5,
            height: 1.2,
          ),
        ).animate(delay: 150.ms).fadeIn(duration: 500.ms).slideY(
              begin: 0.15,
              end: 0,
              curve: Curves.easeOut,
            ),
        const SizedBox(height: 8),
        Text(
          'Start monitoring your incubator today',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
            height: 1.4,
          ),
        ).animate(delay: 250.ms).fadeIn(duration: 500.ms).slideY(
              begin: 0.15,
              end: 0,
              curve: Curves.easeOut,
            ),
      ],
    );
  }

  Widget _buildFormCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 28, 22, 22),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCardBg : Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
        border: isDark
            ? Border.all(color: Colors.white.withValues(alpha: 0.06))
            : Border.all(color: Colors.grey.shade100),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Full Name Field ──
            _buildInputLabel('Full Name', isDark),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _nameCtrl,
              focusNode: _nameFocus,
              nextFocus: _emailFocus,
              hintText: 'John Banda',
              icon: Icons.person_rounded,
              isDark: isDark,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Name is required' : null,
            ).animate(delay: 300.ms).fadeIn(duration: 400.ms).slideY(begin: 0.08, end: 0),

            const SizedBox(height: 18),

            // ── Email Field ──
            _buildInputLabel('Email', isDark),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _emailCtrl,
              focusNode: _emailFocus,
              nextFocus: _passwordFocus,
              hintText: 'you@example.com',
              icon: Icons.email_rounded,
              isDark: isDark,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Email is required';
                if (!RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$')
                    .hasMatch(v.trim())) {
                  return 'Enter a valid email';
                }
                return null;
              },
            ).animate(delay: 400.ms).fadeIn(duration: 400.ms).slideY(begin: 0.08, end: 0),

            const SizedBox(height: 18),

            // ── Password Field ──
            _buildInputLabel('Password', isDark),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _passwordCtrl,
              focusNode: _passwordFocus,
              nextFocus: _confirmFocus,
              hintText: '••••••••',
              icon: Icons.lock_rounded,
              isDark: isDark,
              isPassword: true,
              obscureText: _obscurePassword,
              onToggleVisibility: () {
                HapticFeedback.selectionClick();
                setState(() => _obscurePassword = !_obscurePassword);
              },
              textInputAction: TextInputAction.next,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Password is required';
                if (v.length < 6) return 'Minimum 6 characters';
                return null;
              },
            ).animate(delay: 500.ms).fadeIn(duration: 400.ms).slideY(begin: 0.08, end: 0),

            const SizedBox(height: 18),

            // ── Confirm Password Field ──
            _buildInputLabel('Confirm Password', isDark),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _confirmCtrl,
              focusNode: _confirmFocus,
              hintText: '••••••••',
              icon: Icons.lock_rounded,
              isDark: isDark,
              isPassword: true,
              obscureText: _obscureConfirm,
              onToggleVisibility: () {
                HapticFeedback.selectionClick();
                setState(() => _obscureConfirm = !_obscureConfirm);
              },
              textInputAction: TextInputAction.done,
            //  onFieldSubmitted: (_) => _register(),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Please confirm password';
                if (v != _passwordCtrl.text) return 'Passwords do not match';
                return null;
              },
            ).animate(delay: 600.ms).fadeIn(duration: 400.ms).slideY(begin: 0.08, end: 0),

            const SizedBox(height: 32),

            // ── Register button ──
            SizedBox(
              width: double.infinity,
              height: 54,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: _loading
                      ? AppColors.primary.withValues(alpha: 0.6)
                      : AppColors.primary,
                  boxShadow: _loading
                      ? []
                      : [
                          BoxShadow(
                            color: AppColors.primary
                                .withValues(alpha: isDark ? 0.35 : 0.25),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                            spreadRadius: -2,
                          ),
                        ],
                ),
                child: ElevatedButton(
                  onPressed: _loading ? null : _register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _loading
                        ? const SizedBox(
                            key: ValueKey('loader'),
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation(Colors.white),
                            ),
                          )
                        : Row(
                            key: const ValueKey('text'),
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Create Account',
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.person_add_rounded,
                                size: 20,
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            )
                .animate(delay: 700.ms)
                .fadeIn(duration: 400.ms)
                .slideY(begin: 0.15, end: 0),
          ],
        ),
      ),
    ).animate(delay: 250.ms).fadeIn(duration: 500.ms).slideY(
          begin: 0.05,
          end: 0,
          curve: Curves.easeOut,
        );
  }

  Widget _buildInputLabel(String text, bool isDark) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    required String hintText,
    required IconData icon,
    required bool isDark,
    required FormFieldValidator<String> validator,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    TextCapitalization textCapitalization = TextCapitalization.none,
    bool isPassword = false,
    bool? obscureText,
    VoidCallback? onToggleVisibility,
    ValueChanged<String>? onFieldSubmitted,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText ?? false,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      style: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(
          fontSize: 15,
          color: isDark ? AppColors.darkTextHint : AppColors.textHint,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 16, right: 12),
          child: Icon(
            icon,
            size: 20,
            color: isDark ? AppColors.darkTextHint : AppColors.textHint,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 48,
          minHeight: 48,
        ),
        suffixIcon: isPassword
            ? Padding(
                padding: const EdgeInsets.only(right: 6),
                child: IconButton(
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      obscureText!
                          ? Icons.visibility_off_rounded
                          : Icons.visibility_rounded,
                      key: ValueKey(obscureText),
                      color: isDark ? AppColors.darkTextHint : AppColors.textHint,
                      size: 20,
                    ),
                  ),
                  onPressed: onToggleVisibility,
                ),
              )
            : null,
        filled: true,
        fillColor: isDark ? AppColors.darkElevated : AppColors.background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.04)
                : Colors.grey.shade200,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(
            color: AppColors.primary.withValues(alpha: 0.6),
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
        ),
        errorStyle: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
      onFieldSubmitted: onFieldSubmitted ??
          (_) {
            if (nextFocus != null) {
              nextFocus.requestFocus();
            }
          },
      validator: validator,
    );
  }

  Widget _buildLoginLink(bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Already have an account? ",
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Text(
            'Sign In',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.accentLight : AppColors.primary,
            ),
          ),
        ),
      ],
    ).animate(delay: 800.ms).fadeIn(duration: 400.ms);
  }
}
