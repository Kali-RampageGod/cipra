import 'package:flutter/material.dart';
import 'main.dart'; // Import AppColors and SoftContainer

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Section 1: Account/General Settings
          SoftContainer(
            borderRadius: 20.0,
            padding: EdgeInsets.zero,
            depth: 4.0,
            child: Column(
              children: [
                _buildSettingTile(
                  context,
                  "Notifications",
                  trailing: Switch.adaptive(
                    value: true,
                    onChanged: (v) {},
                    activeColor: AppColors.primaryTeal,
                  ),
                ),
                const Divider(height: 0, indent: 20, endIndent: 20, color: AppColors.darkShadowColor),
                _buildSettingTile(
                  context,
                  "Change Area",
                  onTap: () {
                    // FIX: Changed "/select-area" to the correct route "/selectArea"
                    Navigator.pushNamed(context, "/selectArea");
                  },
                  trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: AppColors.darkNavy),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),

          // Section 2: App Information
          SoftContainer(
            borderRadius: 20.0,
            padding: EdgeInsets.zero,
            depth: 4.0,
            child: _buildSettingTile(
              context,
              "About CIPRA",
              subtitle: "Unified Early Warning System\nVersion 1.0.2",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingTile(BuildContext context, String title, {String? subtitle, Widget? trailing, VoidCallback? onTap}) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.darkNavy),
      ),
      subtitle: subtitle != null ? Text(subtitle, style: TextStyle(color: AppColors.darkNavy.withOpacity(0.7))) : null,
      trailing: trailing,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}