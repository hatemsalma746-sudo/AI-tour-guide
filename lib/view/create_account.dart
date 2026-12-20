
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:ai_tour_guide/view_model/CreateAccount_view_model.dart';

class CreateAccount extends StatelessWidget {
  CreateAccount({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CreateAccountViewModel(),
      child: _CreateAccountBody(formKey: formKey),
    );
  }
}

class _CreateAccountBody extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  const _CreateAccountBody({
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CreateAccountViewModel>(
      builder: (context, viewModel, child) {

        final isDark =
            Theme.of(context).brightness == Brightness.dark;

        // Colors
        final backgroundColor = isDark
            ? const Color(0xff151515)
            : const Color(0xffF6F2EA);

        final fieldColor = isDark
            ? const Color(0xff292929)
            : Colors.white;

        final textColor = isDark
            ? Colors.white
            : const Color(0xff202020);

        final secondaryColor = isDark
            ? const Color(0xff929292)
            : const Color(0xff777777);

        final borderColor = isDark
            ? const Color(0xff3A352B)
            : const Color(0xffD8C8A7);

        const goldColor = Color(0xffC6A15B);

        return Scaffold(
          backgroundColor: backgroundColor,

          body: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.3, -0.7),
                radius: 1.2,
                colors: isDark
                    ? [
                  const Color(0xff30291E),
                  const Color(0xff191919),
                  const Color(0xff111111),
                ]
                    : [
                  const Color(0xffF4EBDD),
                  const Color(0xffFAF8F3),
                  const Color(0xffF1EDE5),
                ],
              ),
            ),

            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),

                child: Form(
                  key: formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      // Back Button

                      InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(50),

                        child: Container(
                          width: 42,
                          height: 42,

                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xff484848)
                                : const Color(0xffE5DED2),
                            shape: BoxShape.circle,
                          ),

                          child: Icon(
                            Icons.arrow_back,
                            color: textColor,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Header

                      Text(
                        'Create account',

                        style: TextStyle(
                          fontSize: 36,
                          fontFamily: 'serif',
                          fontWeight: FontWeight.w400,
                          color: textColor,
                          letterSpacing: -1,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        'Save your visits and keep your history_tab.',
                        style: TextStyle(
                          fontSize: 14,
                          color: secondaryColor,
                        ),
                      ),

                      const SizedBox(height: 26),

                      // Full Name

                      _buildTextField(
                        label: 'Full name',
                        hint: 'Enter your full name',
                        controller: viewModel.nameController,
                        validator: viewModel.validateName,
                        fillColor: fieldColor,
                        textColor: textColor,
                        secondaryColor: secondaryColor,
                        borderColor: borderColor,
                        goldColor: goldColor,
                        isDark: isDark,
                      ),

                      const SizedBox(height: 12),

                      // Email

                      _buildTextField(
                        label: 'Email',
                        hint: 'your@email.com',
                        controller: viewModel.emailController,
                        validator: viewModel.validateEmail,
                        keyboardType: TextInputType.emailAddress,
                        fillColor: fieldColor,
                        textColor: textColor,
                        secondaryColor: secondaryColor,
                        borderColor: borderColor,
                        goldColor: goldColor,
                        isDark: isDark,
                      ),

                      const SizedBox(height: 12),

                      // Password

                      _buildTextField(
                        label: 'Password',
                        hint: 'Enter your password',
                        controller: viewModel.passwordController,
                        validator: viewModel.validatePassword,
                        obscureText: viewModel.obscurePassword,

                        onChanged: viewModel.onPasswordChanged,

                        suffixIcon: IconButton(
                          onPressed:
                          viewModel.togglePasswordVisibility,

                          icon: Icon(
                            viewModel.obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: secondaryColor,
                            size: 20,
                          ),
                        ),

                        fillColor: fieldColor,
                        textColor: textColor,
                        secondaryColor: secondaryColor,
                        borderColor: borderColor,
                        goldColor: goldColor,
                        isDark: isDark,
                      ),

                      const SizedBox(height: 9),

                      // Password Strength
                      Row(
                        children: List.generate(3, (index) {
                          final strength = viewModel.passwordStrength;

                          Color indicatorColor = isDark
                              ? const Color(0xff393939)
                              : const Color(0xffDDDDDD);

                          if (index < strength) {
                            if (strength == 1) {
                              indicatorColor = const Color(0xffE05252);
                            } else if (strength == 2) {
                              indicatorColor = const Color(0xffE9A23B);
                            } else if (strength == 3) {
                              indicatorColor = const Color(0xff4CAF50);
                            }
                          }

                          return Expanded(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              height: 5,
                              margin: EdgeInsets.only(
                                right: index == 3 ? 0 : 5,
                              ),
                              decoration: BoxDecoration(
                                color: indicatorColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 6),

                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          viewModel.passwordStrengthText,
                          key: ValueKey(viewModel.passwordStrengthText),
                          style: TextStyle(
                            fontSize: 11,
                            color: viewModel.passwordStrength == 1
                                ? const Color(0xffE05252)
                                : viewModel.passwordStrength == 2
                                ? const Color(0xffE9A23B)
                                : viewModel.passwordStrength == 4
                                ? const Color(0xff4CAF50)
                                : secondaryColor,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Preferred Language

                      Text(
                        'Preferred language',
                        style: TextStyle(
                          fontSize: 14,
                          color: secondaryColor,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          _buildLanguageButton(
                            language: 'EN',
                            viewModel: viewModel,
                            isDark: isDark,
                            textColor: textColor,
                          ),

                          const SizedBox(width: 9),

                          _buildLanguageButton(
                            language: 'عربي',
                            viewModel: viewModel,
                            isDark: isDark,
                            textColor: textColor,
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Create Account Button

                      SizedBox(
                        width: double.infinity,
                        height: 50,

                        child: ElevatedButton(
                          onPressed: viewModel.isLoading
                              ? null
                              : () async {
                            if (formKey.currentState!
                                .validate()) {
                              await viewModel.createAccount();
                            }
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark
                                ? Colors.white
                                : const Color(0xff202020),

                            foregroundColor: isDark
                                ? Colors.black
                                : Colors.white,

                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(30),
                            ),
                          ),

                          child: viewModel.isLoading
                              ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                              : const Text(
                            'Create account',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // OR Divider

                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: borderColor,
                              thickness: 1,
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                            ),

                            child: Text(
                              'or',
                              style: TextStyle(
                                color: secondaryColor,
                                fontSize: 13,
                              ),
                            ),
                          ),

                          Expanded(
                            child: Divider(
                              color: borderColor,
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 17),

                      // Google Sign Up

                      SizedBox(
                        width: double.infinity,
                        height: 52,

                        child: OutlinedButton(
                          onPressed: viewModel.signUpWithGoogle,

                          style: OutlinedButton.styleFrom(
                            backgroundColor: fieldColor,

                            side: BorderSide(
                              color: borderColor,
                              width: 1,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(30),
                            ),
                          ),

                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.center,

                            children: [
                              const Text(
                                'G',
                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xffDB4437),
                                ),
                              ),

                              const SizedBox(width: 13),

                              Text(
                                'Sign up with Google',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: secondaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Text Field Widget

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required String? Function(String?) validator,
    required Color fillColor,
    required Color textColor,
    required Color secondaryColor,
    required Color borderColor,
    required Color goldColor,
    required bool isDark,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    Function(String)? onChanged,
  }) {

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      validator: validator,

      style: TextStyle(
        color: textColor,
        fontSize: 14,
      ),

      decoration: InputDecoration(
        labelText: label,

        floatingLabelBehavior:
        FloatingLabelBehavior.auto,

        labelStyle: TextStyle(
          color: secondaryColor,
          fontSize: 12,
        ),

        hintStyle: TextStyle(
          color: secondaryColor,
          fontSize: 14,
        ),

        filled: true,
        fillColor: fillColor,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),

        suffixIcon: suffixIcon,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),

          borderSide: BorderSide(
            color: isDark
                ? Colors.transparent
                : borderColor,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),

          borderSide: BorderSide(
            color: goldColor,
            width: 1.4,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),

          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),

          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
      ),
    );
  }

  // Language Button

  Widget _buildLanguageButton({
    required String language,
    required CreateAccountViewModel viewModel,
    required bool isDark,
    required Color textColor,
  }) {

    final isSelected =
        viewModel.selectedLanguage == language;

    return GestureDetector(
      onTap: () {
        viewModel.changeLanguage(language);
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),

        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 8,
        ),

        decoration: BoxDecoration(
          color: isSelected
              ? (isDark
              ? Colors.white70
              : const Color(0xff202020))
              : (isDark
              ? const Color(0xff292929)
              : const Color(0xffE5DED2)),

          borderRadius: BorderRadius.circular(30),
        ),

        child: Text(
          language,

          style: TextStyle(
            fontSize: 13,

            color: isSelected
                ? (isDark ? Colors.black : Colors.white)
                : textColor,

            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

