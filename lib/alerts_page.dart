import 'package:flutter/material.dart';
import 'main.dart'; // Import AppColors and SoftContainer

class AlertsPage extends StatelessWidget {
  final String? userArea;
  const AlertsPage({super.key, this.userArea});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Alerts"),
        centerTitle: false,
        backgroundColor: AppColors.softBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildAlertCard(
            context,
            "Water Level Rising",
            "Dadar • 10 mins ago",
            'Critical',
            Colors.blue,
            Icons.water_damage,
            "Immediate action: Avoid low-lying areas and secure valuables.",
          ),
          _buildAlertCard(
            context,
            "Heavy Traffic",
            "Bandra • 5 mins ago",
            'High',
            Colors.orange,
            Icons.traffic,
            "Recommendation: Use an alternative route or delay travel by 30 minutes.",
          ),
          _buildAlertCard(
            context,
            "Garbage Overflow",
            "Ghatkopar • 1 hour ago",
            'Medium',
            Colors.green,
            Icons.delete,
            "Information: Contact local municipal corporation if issue persists.",
          ),
        ],
      ),
    );
  }

  // Stylish Alert Card with Floating Layers and Recommendation Box
  Widget _buildAlertCard(
      BuildContext context,
      String title,
      String subtitle,
      String severity,
      Color severityColor,
      IconData icon,
      String recommendation) {
    
    // Gradient for the severity indicator chip
    Color lightColor = severityColor.withOpacity(0.2);
    Color darkColor = severityColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: SoftContainer(
        borderRadius: AppColors.borderRadius,
        padding: EdgeInsets.zero, // Padding handled internally
        depth: 5.0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  // Icon with Neumorphic Background
                  SoftContainer(
                    borderRadius: 18.0,
                    padding: const EdgeInsets.all(12),
                    depth: 2.0,
                    baseColor: AppColors.softLavender,
                    child: Icon(icon, color: severityColor, size: 28),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkNavy),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: TextStyle(
                              fontSize: 14,
                              color: AppColors.darkNavy.withOpacity(0.7)),
                        ),
                      ],
                    ),
                  ),
                  // Severity Color Indicator Chip (Gradient)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        colors: [lightColor, darkColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: darkColor.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    ),
                    child: Text(
                      severity,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            
            // RECOMMENDATION BOX (Floating Layer with Subtle Gradient)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.softBackground.withOpacity(0.8), // Semi-transparent for glass effect
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(AppColors.borderRadius)),
                border: Border(top: BorderSide(color: AppColors.softLavender, width: 1)),
                gradient: LinearGradient(
                  colors: [AppColors.softLavender.withOpacity(0.4), Colors.white.withOpacity(0.1)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.8),
                    offset: const Offset(0, -1),
                    blurRadius: 5,
                  )
                ]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline, color: AppColors.primaryTeal, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        "Recommendation",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkNavy),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    recommendation,
                    style: TextStyle(
                        fontSize: 14,
                        color: AppColors.darkNavy.withOpacity(0.8)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}