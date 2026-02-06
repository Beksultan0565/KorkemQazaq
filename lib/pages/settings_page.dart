import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

const String baseUrl = 'http://localhost:8080';

class SettingsPage extends StatefulWidget {
  final Map<String, dynamic> user;

  const SettingsPage({Key? key, required this.user}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with SingleTickerProviderStateMixin {
  late String _username;
  late String _email;
  late String _userId;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  bool _notificationsEnabled = true;
  bool _emailNotifications = false;
  bool _pushNotifications = true;
  bool _darkMode = false;
  String _selectedLanguage = 'kk';
  bool _biometricEnabled = false;

  // Цветовая схема
  static const Color primaryDark = Color(0xFF1A1F36);
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color accentTeal = Color(0xFF00BFA6);
  static const Color accentOrange = Color(0xFFFF6B6B);
  static const Color bgLight = Color(0xFFF8F9FC);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2D3748);
  static const Color textGray = Color(0xFF718096);

  @override
  void initState() {
    super.initState();
    _username = widget.user['username'] ?? 'Қонақ';
    _email = widget.user['email'] ?? _username;
    _userId = widget.user['id']?.toString() ?? '0';

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();

    _loadSettings();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // Загрузка настроек из SharedPreferences
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notificationsEnabled = prefs.getBool('notifications') ?? true;
      _emailNotifications = prefs.getBool('email_notifications') ?? false;
      _pushNotifications = prefs.getBool('push_notifications') ?? true;
      _darkMode = prefs.getBool('dark_mode') ?? false;
      _selectedLanguage = prefs.getString('language') ?? 'kk';
      _biometricEnabled = prefs.getBool('biometric') ?? false;
    });
  }

  // Сохранение настроек
  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications', _notificationsEnabled);
    await prefs.setBool('email_notifications', _emailNotifications);
    await prefs.setBool('push_notifications', _pushNotifications);
    await prefs.setBool('dark_mode', _darkMode);
    await prefs.setString('language', _selectedLanguage);
    await prefs.setBool('biometric', _biometricEnabled);

    _showSnackBar('Баптаулар сақталды', true);
  }

  // ЖАҢА: Шығу функциясы
  Future<void> _logout() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    accentOrange.withOpacity(0.2),
                    accentOrange.withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.logout_rounded, color: accentOrange),
            ),
            const SizedBox(width: 12),
            const Text("Шығу"),
          ],
        ),
        content: const Text(
          "Аккаунттан шығуға сенімдісіз бе?",
          style: TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Болдырмау",
              style: TextStyle(color: textGray, fontWeight: FontWeight.w600),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [primaryBlue, accentTeal]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ElevatedButton(
              onPressed: () async {
                Navigator.pop(context); // Диалогты жабу
                await _performLogout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Шығу",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Шығуды орындау
  Future<void> _performLogout() async {
    try {
      // SharedPreferences тазалау
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      // Login экранына өту
      if (!mounted) return;

      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);

      _showSnackBar('Сәтті шықтыңыз', true);
    } catch (e) {
      _showSnackBar('Қате: $e', false);
    }
  }

  // Изменение пароля через API
  Future<void> _changePassword() async {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: cardWhite,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 24,
            right: 24,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          primaryBlue.withOpacity(0.2),
                          accentTeal.withOpacity(0.2),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.lock_outline, color: primaryBlue),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    "Құпия сөзді өзгерту",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildPasswordField(
                oldPasswordController,
                "Ескі құпия сөз",
                Icons.lock_open_outlined,
              ),
              const SizedBox(height: 16),
              _buildPasswordField(
                newPasswordController,
                "Жаңа құпия сөз",
                Icons.lock_outline,
              ),
              const SizedBox(height: 16),
              _buildPasswordField(
                confirmPasswordController,
                "Құпия сөзді растау",
                Icons.lock_outline,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: primaryBlue, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        "Болдырмау",
                        style: TextStyle(
                          color: primaryBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [primaryBlue, accentTeal],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: primaryBlue.withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () async {
                          final oldPass = oldPasswordController.text;
                          final newPass = newPasswordController.text;
                          final confirmPass = confirmPasswordController.text;

                          if (oldPass.isEmpty ||
                              newPass.isEmpty ||
                              confirmPass.isEmpty) {
                            _showSnackBar('Барлық өрістерді толтырыңыз', false);
                            return;
                          }

                          if (newPass.length < 6) {
                            _showSnackBar(
                              'Жаңа құпия сөз кемінде 6 таңбадан тұруы керек',
                              false,
                            );
                            return;
                          }

                          if (newPass != confirmPass) {
                            _showSnackBar(
                              'Құпия сөздер сәйкес келмейді',
                              false,
                            );
                            return;
                          }

                          await _updatePasswordInDB(oldPass, newPass);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          "Сақтау",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPasswordField(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: textGray),
        prefixIcon: Icon(icon, color: primaryBlue),
        filled: true,
        fillColor: bgLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primaryBlue, width: 2),
        ),
      ),
    );
  }

  // API: Обновление пароля
  Future<void> _updatePasswordInDB(String oldPass, String newPass) async {
    try {
      final uri = Uri.parse('$baseUrl/change-password');
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'userId': _userId,
              'oldPassword': oldPass,
              'newPassword': newPass,
            }),
          )
          .timeout(const Duration(seconds: 10));

      final body = response.body.isNotEmpty ? jsonDecode(response.body) : {};

      if (response.statusCode >= 200 && response.statusCode < 300) {
        _showSnackBar('Құпия сөз өзгертілді', true);
      } else {
        final error = body['error'] ?? 'Құпия сөзді өзгерту сәтсіз аяқталды';
        _showSnackBar(error, false);
      }
    } catch (e) {
      _showSnackBar('Желі қатесі: $e', false);
    }
  }

  // Изменение username/email
  Future<void> _editProfile() async {
    final usernameController = TextEditingController(text: _username);
    final emailController = TextEditingController(text: _email);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: cardWhite,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 24,
            right: 24,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "Профильді өңдеу",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: "Пайдаланушы аты",
                  labelStyle: TextStyle(color: textGray),
                  prefixIcon: Icon(Icons.person_outline, color: primaryBlue),
                  filled: true,
                  fillColor: bgLight,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: primaryBlue, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(color: textGray),
                  prefixIcon: Icon(Icons.email_outlined, color: primaryBlue),
                  filled: true,
                  fillColor: bgLight,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: primaryBlue, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: primaryBlue, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        "Болдырмау",
                        style: TextStyle(
                          color: primaryBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [primaryBlue, accentTeal],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: primaryBlue.withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () async {
                          final newUsername = usernameController.text.trim();
                          final newEmail = emailController.text.trim();

                          if (newUsername.isEmpty || newEmail.isEmpty) {
                            _showSnackBar('Өрістерді толтырыңыз', false);
                            return;
                          }

                          await _updateProfileInDB(newUsername, newEmail);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          "Сақтау",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // API: Обновление профиля
  Future<void> _updateProfileInDB(String newUsername, String newEmail) async {
    try {
      final uri = Uri.parse('$baseUrl/update-profile');
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'userId': _userId,
              'username': newUsername,
              'email': newEmail,
            }),
          )
          .timeout(const Duration(seconds: 10));

      final body = response.body.isNotEmpty ? jsonDecode(response.body) : {};

      if (response.statusCode >= 200 && response.statusCode < 300) {
        setState(() {
          _username = newUsername;
          _email = newEmail;
        });
        _showSnackBar('Профиль жаңартылды', true);
      } else {
        final error = body['error'] ?? 'Профильді жаңарту сәтсіз аяқталды';
        _showSnackBar(error, false);
      }
    } catch (e) {
      _showSnackBar('Желі қатесі: $e', false);
    }
  }

  // Удаление аккаунта
  Future<void> _deleteAccount() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.warning_amber_rounded, color: Colors.red),
            ),
            const SizedBox(width: 12),
            const Text("Аккаунтты жою"),
          ],
        ),
        content: const Text(
          "Бұл әрекетті болдырмау мүмкін емес. Барлық деректеріңіз жойылады.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Болдырмау", style: TextStyle(color: textGray)),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.red, Colors.red[700]!]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await _deleteAccountFromDB();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Жою", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  // API: Удаление аккаунта
  Future<void> _deleteAccountFromDB() async {
    try {
      final uri = Uri.parse('$baseUrl/delete-account');
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'userId': _userId}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        _showSnackBar('Аккаунт жойылды', true);
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
      } else {
        final body = response.body.isNotEmpty ? jsonDecode(response.body) : {};
        final error = body['error'] ?? 'Аккаунтты жою сәтсіз аяқталды';
        _showSnackBar(error, false);
      }
    } catch (e) {
      _showSnackBar('Желі қатесі: $e', false);
    }
  }

  void _showSnackBar(String message, bool isSuccess) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isSuccess ? Icons.check_circle : Icons.error_outline,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isSuccess ? accentTeal : Colors.red[700],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: cardWhite,
        elevation: 0,
        title: Text(
          "Баптаулар",
          style: TextStyle(
            color: textDark,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section
              _buildSectionTitle("Профиль", Icons.person_outline),
              const SizedBox(height: 12),
              _buildCard([
                _buildSettingTile(
                  Icons.edit_outlined,
                  "Профильді өңдеу",
                  "Аты, email өзгерту",
                  primaryBlue,
                  () => _editProfile(),
                ),
                _buildDivider(),
                _buildSettingTile(
                  Icons.lock_outline,
                  "Құпия сөзді өзгерту",
                  "Қауіпсіздік баптаулары",
                  accentTeal,
                  () => _changePassword(),
                ),
              ]),

              const SizedBox(height: 24),

              // Notifications
              _buildSectionTitle(
                "Хабарландырулар",
                Icons.notifications_outlined,
              ),
              const SizedBox(height: 12),
              _buildCard([
                _buildSwitchTile(
                  Icons.notifications_active_outlined,
                  "Хабарландырулар",
                  "Барлық хабарламалар",
                  _notificationsEnabled,
                  (val) {
                    setState(() => _notificationsEnabled = val);
                    _saveSettings();
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  Icons.email_outlined,
                  "Email хабарламалар",
                  "Поштаға хабарлама алу",
                  _emailNotifications,
                  (val) {
                    setState(() => _emailNotifications = val);
                    _saveSettings();
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  Icons.phone_android_outlined,
                  "Push хабарламалар",
                  "Телефонға хабарлама",
                  _pushNotifications,
                  (val) {
                    setState(() => _pushNotifications = val);
                    _saveSettings();
                  },
                ),
              ]),

              const SizedBox(height: 24),

              // Preferences
              _buildSectionTitle("Қалаулар", Icons.tune_outlined),
              const SizedBox(height: 12),
              _buildCard([
                _buildSwitchTile(
                  Icons.dark_mode_outlined,
                  "Түнгі режим",
                  "Қараңғы тақырып",
                  _darkMode,
                  (val) {
                    setState(() => _darkMode = val);
                    _saveSettings();
                  },
                ),
                _buildDivider(),
                _buildSettingTile(
                  Icons.language_outlined,
                  "Тіл",
                  _getLanguageName(_selectedLanguage),
                  const Color(0xFF9C27B0),
                  () => _showLanguageDialog(),
                ),
              ]),

              const SizedBox(height: 24),

              // Security
              _buildSectionTitle("Қауіпсіздік", Icons.security_outlined),
              const SizedBox(height: 12),
              _buildCard([
                _buildSwitchTile(
                  Icons.fingerprint_outlined,
                  "Биометрия",
                  "Саусақ ізі / Face ID",
                  _biometricEnabled,
                  (val) {
                    setState(() => _biometricEnabled = val);
                    _saveSettings();
                  },
                ),
                _buildDivider(),
                _buildSettingTile(
                  Icons.privacy_tip_outlined,
                  "Құпиялылық",
                  "Деректер қауіпсіздігі",
                  accentOrange,
                  () =>
                      _showSnackBar('Құпиялылық баптаулары әзірленуде', false),
                ),
              ]),

              const SizedBox(height: 24),

              // ЖАҢА: Logout Section
              _buildSectionTitle("Шығу", Icons.logout_rounded),
              const SizedBox(height: 12),
              _buildCard([
                _buildSettingTile(
                  Icons.logout_rounded,
                  "Шығу",
                  "Аккаунттан шығу",
                  accentOrange,
                  () => _logout(),
                ),
              ]),

              const SizedBox(height: 24),

              // Danger Zone
              _buildSectionTitle("Қауіпті аймақ", Icons.warning_amber_rounded),
              const SizedBox(height: 12),
              _buildCard([
                _buildSettingTile(
                  Icons.delete_forever_outlined,
                  "Аккаунтты жою",
                  "Барлық деректерді жою",
                  Colors.red,
                  () => _deleteAccount(),
                ),
              ]),

              const SizedBox(height: 40),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [primaryBlue, accentTeal]),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: primaryBlue.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton.icon(
                    onPressed: _saveSettings,
                    icon: const Icon(Icons.save_outlined, color: Colors.white),
                    label: const Text(
                      "Баптауларды сақтау",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                primaryBlue.withOpacity(0.2),
                accentTeal.withOpacity(0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: primaryBlue, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ],
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingTile(
    IconData icon,
    String title,
    String subtitle,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color.withOpacity(0.2), color.withOpacity(0.1)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: textGray),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: textGray, size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
    IconData icon,
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  primaryBlue.withOpacity(0.2),
                  accentTeal.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryBlue, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(subtitle, style: TextStyle(fontSize: 13, color: textGray)),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged, activeColor: accentTeal),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      color: Colors.grey[100],
      indent: 16,
      endIndent: 16,
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'kk':
        return '🇰🇿 Қазақша';
      case 'ru':
        return '🇷🇺 Русский';
      case 'en':
        return '🇬🇧 English';
      default:
        return 'Қазақша';
    }
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryBlue.withOpacity(0.2),
                    accentTeal.withOpacity(0.2),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.language, color: primaryBlue),
            ),
            const SizedBox(width: 12),
            const Text("Тілді таңдаңыз"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _languageOption('kk', '🇰🇿 Қазақша'),
            const SizedBox(height: 8),
            _languageOption('ru', '🇷🇺 Русский'),
            const SizedBox(height: 8),
            _languageOption('en', '🇬🇧 English'),
          ],
        ),
      ),
    );
  }

  Widget _languageOption(String code, String name) {
    final isSelected = _selectedLanguage == code;
    return InkWell(
      onTap: () {
        setState(() => _selectedLanguage = code);
        _saveSettings();
        Navigator.pop(context);
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    primaryBlue.withOpacity(0.1),
                    accentTeal.withOpacity(0.1),
                  ],
                )
              : null,
          color: isSelected ? null : bgLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? primaryBlue : Colors.grey[300]!,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Text(name, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [primaryBlue, accentTeal]),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 16),
              ),
          ],
        ),
      ),
    );
  }
}
