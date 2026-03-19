import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateScreen extends StatefulWidget {
  const UpdateScreen({
    super.key,
    required this.getNamePath,
    required this.getMailPath,
    required this.getPasswordPath,
  });
  final String getNamePath;
  final String getMailPath;
  final String getPasswordPath;

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController nameUController = TextEditingController();
  final TextEditingController emailUController = TextEditingController();
  final TextEditingController passwordUController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _updateSuccess = false;

  late AnimationController _animController;
  late Animation<double> _slideAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    nameUController.text = widget.getNamePath;
    emailUController.text = widget.getMailPath;
    passwordUController.text = widget.getPasswordPath;

    _animController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );
    _slideAnim = Tween<double>(begin: 40, end: 0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    nameUController.dispose();
    emailUController.dispose();
    passwordUController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF060D1A),
      body: Stack(
        children: [
          // Background blobs
          Positioned(
            top: -80,
            left: -60,
            child: _blob(240, Color(0xFF0D3B6E), 0.5),
          ),
          Positioned(
            bottom: -60,
            right: -40,
            child: _blob(200, Color(0xFF0A4A35), 0.4),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: AnimatedBuilder(
                  animation: _animController,
                  builder: (context, child) => Transform.translate(
                    offset: Offset(0, _slideAnim.value),
                    child: Opacity(opacity: _fadeAnim.value, child: child),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),

                      // Back button
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.1)),
                          ),
                          child: Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white70, size: 18),
                        ),
                      ),

                      SizedBox(height: 32),

                      // Header
                      _buildHeader(),

                      SizedBox(height: 36),

                      // Form Card
                      _buildFormCard(),

                      SizedBox(height: 24),

                      // Success message
                      if (_updateSuccess)
                        AnimatedOpacity(
                          opacity: _updateSuccess ? 1 : 0,
                          duration: Duration(milliseconds: 400),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              color: Color(0xFF00897B).withOpacity(0.15),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                  color: Color(0xFF00BFA5).withOpacity(0.3)),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle_outline_rounded,
                                    color: Color(0xFF00BFA5), size: 22),
                                SizedBox(width: 10),
                                Text(
                                  "Profile updated successfully!",
                                  style: TextStyle(
                                      color: Color(0xFF00BFA5), fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),

                      SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFF00695C).withOpacity(0.2),
            borderRadius: BorderRadius.circular(14),
            border:
            Border.all(color: Color(0xFF00897B).withOpacity(0.3)),
          ),
          child: Icon(Icons.manage_accounts_rounded,
              color: Color(0xFF26A69A), size: 28),
        ),
        SizedBox(height: 20),
        Text(
          "Edit\nProfile",
          style: TextStyle(
            color: Colors.white,
            fontSize: 44,
            fontWeight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -1,
          ),
        ),
        SizedBox(height: 10),
        Text(
          "Update your account information below",
          style: TextStyle(
            color: Colors.white38,
            fontSize: 14,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildFormCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
                color: Colors.white.withOpacity(0.09), width: 1.2),
          ),
          child: Column(
            children: [
              // Avatar initials
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E88E5), Color(0xFF00897B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Text(
                    nameUController.text.isNotEmpty
                        ? nameUController.text[0].toUpperCase()
                        : "?",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 28),

              _buildTextField(
                controller: nameUController,
                label: "Full Name",
                icon: Icons.person_outline_rounded,
              ),
              SizedBox(height: 16),
              _buildTextField(
                controller: emailUController,
                label: "Email Address",
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),
              _buildPasswordField(),

              SizedBox(height: 30),
              _buildUpdateButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white38, fontSize: 15),
        floatingLabelStyle:
        TextStyle(color: Color(0xFF26A69A), fontSize: 13),
        prefixIcon: Icon(icon, color: Colors.white24, size: 22),
        filled: true,
        fillColor: Colors.white.withOpacity(0.04),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
          BorderSide(color: Colors.white.withOpacity(0.08), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
          BorderSide(color: Color(0xFF00897B), width: 1.8),
        ),
        contentPadding:
        EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      ),
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: passwordUController,
      obscureText: _obscurePassword,
      style: TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        labelText: "Password",
        labelStyle: TextStyle(color: Colors.white38, fontSize: 15),
        floatingLabelStyle:
        TextStyle(color: Color(0xFF26A69A), fontSize: 13),
        prefixIcon:
        Icon(Icons.lock_outline_rounded, color: Colors.white24, size: 22),
        suffixIcon: GestureDetector(
          onTap: () =>
              setState(() => _obscurePassword = !_obscurePassword),
          child: Icon(
            _obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: Colors.white30,
            size: 22,
          ),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.04),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
          BorderSide(color: Colors.white.withOpacity(0.08), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Color(0xFF00897B), width: 1.8),
        ),
        contentPadding:
        EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      ),
    );
  }

  Widget _buildUpdateButton() {
    return GestureDetector(
      onTap: _isLoading ? null : updateData,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _isLoading
                ? [Color(0xFF1A3A6E), Color(0xFF1A3A6E)]
                : [Color(0xFF00695C), Color(0xFF1565C0)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: _isLoading
              ? []
              : [
            BoxShadow(
              color: Color(0xFF00897B).withOpacity(0.35),
              blurRadius: 24,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Center(
          child: _isLoading
              ? SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
                color: Colors.white, strokeWidth: 2.5),
          )
              : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.save_rounded, color: Colors.white, size: 20),
              SizedBox(width: 10),
              Text(
                "Save Changes",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _blob(double size, Color color, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withOpacity(opacity), Colors.transparent],
        ),
      ),
    );
  }

  updateData() async {
    setState(() {
      _isLoading = true;
      _updateSuccess = false;
    });

    await FirebaseFirestore.instance
        .collection('todo')
        .doc('XMIYNEOddZgcm2dz6gTH')
        .update({
      "name": nameUController.text.trim(),
      "email": emailUController.text.trim(),
      "password": passwordUController.text.trim(),
    });

    setState(() {
      _isLoading = false;
      _updateSuccess = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("✅ Profile updated!"),
        backgroundColor: Color(0xFF00695C),
        behavior: SnackBarBehavior.floating,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}