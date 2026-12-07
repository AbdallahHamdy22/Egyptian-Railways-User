import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/static_data.dart';
import '../home/home_screen.dart';
import 'login_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _codeController =
      TextEditingController(text: StaticData.currentStaff.employeeCode);
  final _passController = TextEditingController(text: '12345678');
  bool _obscurePassword = true;
  bool _rememberMe = true;
  String _selectedWindow = 'القاهرة · شباك 2';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom:12 ,right:16 ,left:16 ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Container(
                  width: 76,
                  height: 76,
                  decoration: const BoxDecoration(
                    color: AppColors.softBlueBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.confirmation_number_outlined,
                    color: AppColors.primaryRed,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(AppStrings.staffLoginTitle,
                    style: AppFonts.displayTitle),
                const SizedBox(height: 8),
                const Text(AppStrings.staffLoginSubtitle,
                    style: AppFonts.subtitle),
                const SizedBox(height: 28),
                LoginTextField(
                  label: AppStrings.employeeCode,
                  controller: _codeController,
                  prefixIcon: Icons.person_outline,
                  isFocusedStyle: true,
                ),
                const SizedBox(height: 16),
                LoginTextField(
                  label: AppStrings.password,
                  controller: _passController,
                  prefixIcon: Icons.lock_outline,
                  obscureText: _obscurePassword,
                  suffixWidget: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.slateGray,
                      size: 20,
                    ),
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
                const SizedBox(height: 16),
                StationWindowSelector(
                  label: AppStrings.stationWindow,
                  selectedValue: _selectedWindow,
                  onTap: () {
                    setState(() {
                      _selectedWindow = _selectedWindow == 'القاهرة · شباك 2'
                          ? 'أسيوط · شباك 1'
                          : 'القاهرة · شباك 2';
                    });
                  },
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => setState(() => _rememberMe = !_rememberMe),
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: _rememberMe
                                  ? AppColors.navyDark
                                  : AppColors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: AppColors.navyDark),
                            ),
                            child: _rememberMe
                                ? const Icon(Icons.check,
                                    color: AppColors.white, size: 15)
                                : null,
                          ),
                          const SizedBox(width: 8),
                          const Text(AppStrings.rememberMe,
                              style: AppFonts.bodyMedium),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        AppStrings.forgotPassword,
                        style: AppFonts.bodyMedium
                            .copyWith(color: AppColors.linkBlue),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                PrimaryActionButton(
                  label: AppStrings.loginBtn,
                  icon: Icons.lock_outline,
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
