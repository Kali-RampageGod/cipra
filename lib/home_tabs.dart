import 'package:flutter/material.dart';
import 'main.dart'; // For AppColors & SoftContainer

// --- Custom Colors ---
class CustomColors {
  static const Color primaryBlue = Color(0xFF292a76);
  static const Color primaryTeal = AppColors.primaryTeal;
  static const Color darkNavy = AppColors.darkNavy;
  static const Color softBackground = AppColors.softBackground;
  static const Color whiteSurface = Colors.white;
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color softGrey = Color(0xFFEBEBEB);
  static const Color softCyan = Color(0xFF80DEEA);
  static const Color softPurple = Color(0xFFB39DDB);
}

class HomeTabs extends StatefulWidget {
  final String userArea;
  const HomeTabs({super.key, required this.userArea});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> with TickerProviderStateMixin {
  late TabController _tabController;

  // Zone-wise areas
  List<String> areas = [
    "Dadar", "Bandra", "Ghatkopar", "Andheri", "Mulund",
    "Thane", "Kurla", "Vashi", "Borivali", "Chembur",
    "Powai", "Colaba", "Sion", "Kandivali", "Malad"
  ];

  String currentLocation = "";
  String trafficSource = "";
  String trafficDestination = "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    // Default selections
    currentLocation = widget.userArea;
    trafficSource = widget.userArea;
    trafficDestination = areas[0];

    // Open drawer automatically after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Scaffold.maybeOf(context) != null) {
        Scaffold.of(context).openDrawer();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Severity colors
  Color severityColor(String s) {
    switch (s.toLowerCase()) {
      case 'critical':
        return const Color(0xFFCE2E27);
      case 'high':
        return const Color(0xFFF4B01B);
      case 'medium':
        return const Color(0xFF48B073);
      default:
        return AppColors.primaryTeal;
    }
  }

  // Time ago helper
  String timeAgo(DateTime t) {
    final diff = DateTime.now().difference(t);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.softBackground,
      drawer: _buildSideDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildTabBar(),
            const SizedBox(height: 16),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildTabContent("Water"),
                  _buildTabContent("Traffic"),
                  _buildTabContent("Hygiene"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------ SIDE DRAWER ------------------
  Widget _buildSideDrawer() {
    return Drawer(
      child: Container(
        padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [CustomColors.primaryBlue, Colors.purple.shade700],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(height: 40),
            _buildDrawerItem("Alerts Summary", Icons.notifications_active_outlined),
            const SizedBox(height: 15),
            Divider(color: Colors.white.withOpacity(0.3)),
            const SizedBox(height: 10),
            _buildDrawerItem("Settings", Icons.settings_outlined),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(String title, IconData icon) {
    String? route;
    String? area = widget.userArea;
    if (title == "Alerts Summary") route = "/alert";
    if (title == "Settings") route = "/settings";

    return InkWell(
      onTap: () {
        Navigator.of(context).pop();
        if (route != null) {
          Navigator.of(context).pushNamed(
            route,
            arguments: route == "/alert" ? area : null,
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 15),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------ HEADER ------------------
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome,",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: CustomColors.darkNavy.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Dashboard - $currentLocation",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: CustomColors.darkNavy,
                ),
              ),
            ],
          ),
          Builder(builder: (context) {
            return SoftContainer(
              depth: 3,
              borderRadius: 15,
              padding: const EdgeInsets.all(8),
              child: IconButton(
                icon: Icon(Icons.menu_rounded, size: 28, color: CustomColors.darkNavy),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ------------------ TAB BAR ------------------
  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 50,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: CustomColors.whiteSurface,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: TabBar(
          controller: _tabController,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: LinearGradient(
              colors: [CustomColors.primaryTeal, CustomColors.softCyan],
            ),
          ),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey[600],
          labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          tabs: const [
            Tab(text: "Water"),
            Tab(text: "Traffic"),
            Tab(text: "Hygiene"),
          ],
        ),
      ),
    );
  }

  // ------------------ TAB CONTENT ------------------
  Widget _buildTabContent(String tabName) {
    List<Map<String, dynamic>> homeTabAlerts = [
      {
        'title': 'Water Stress Level Medium',
        'subtitle': 'Current level in $currentLocation',
        'severity': 'medium',
        'time': DateTime.now().subtract(const Duration(minutes: 30)),
        'recommendation': 'Maintain regular water usage. Stay informed.',
        'icon': Icons.water_drop,
      },
      {
        'title': 'Heavy Traffic',
        'subtitle': '$trafficSource to $trafficDestination',
        'severity': 'high',
        'time': DateTime.now().subtract(const Duration(minutes: 5)),
        'recommendation': 'Use alternative route or delay travel by 30 mins.',
        'icon': Icons.traffic,
      },
      {
        'title': 'Garbage Overflow',
        'subtitle': '$currentLocation - 1 hour ago',
        'severity': 'medium',
        'time': DateTime.now().subtract(const Duration(hours: 1)),
        'recommendation': 'Contact local municipal corporation if issue persists.',
        'icon': Icons.delete,
      },
    ];

    // Filter alerts based on tab
    List<Map<String, dynamic>> filteredAlerts = homeTabAlerts.where((alert) {
      if (tabName == "Water") return alert['title'].toLowerCase().contains('water');
      if (tabName == "Traffic") return alert['title'].toLowerCase().contains('traffic');
      if (tabName == "Hygiene") return alert['title'].toLowerCase().contains('garbage');
      return false;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGradientHeader(tabName),
          const SizedBox(height: 16),
          if (tabName == "Traffic")
            _buildTrafficLocationInput()
          else
            _buildSingleLocationInput(currentLocation),
          const SizedBox(height: 20),
          const Text("Recent Alerts", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: CustomColors.darkNavy)),
          const SizedBox(height: 12),
          _buildAlertsAndRecommendationsList(filteredAlerts),
          const SizedBox(height: 20),
          const Text("Prediction Trend", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: CustomColors.darkNavy)),
          const SizedBox(height: 12),
          _buildPredictionGraph(tabName),
        ],
      ),
    );
  }

  // ------------------ LOCATION INPUT WIDGETS ------------------
  Widget _buildSingleLocationInput(String area) {
    return SoftContainer(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      borderRadius: 28,
      depth: 5,
      child: Row(
        children: [
          const Icon(Icons.place_rounded, color: AppColors.primaryTeal, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: currentLocation,
                isExpanded: true,
                items: areas.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.darkNavy)),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    currentLocation = newValue!;
                  });
                },
              ),
            ),
          ),
         
        ],
      ),
    );
  }

  Widget _buildTrafficLocationInput() {
    return SoftContainer(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      borderRadius: 28.0,
      depth: 5,
      child: Column(
        children: [
          _locationRow("Source", trafficSource, (val) {
            setState(() {
              trafficSource = val!;
            });
          }),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
            child: Divider(height: 1, color: CustomColors.softGrey),
          ),
          _locationRow("Destination", trafficDestination, (val) {
            setState(() {
              trafficDestination = val!;
            });
          }),
        ],
      ),
    );
  }

  Widget _locationRow(String label, String currentValue, ValueChanged<String?> onChanged) {
    return Row(
      children: [
        Icon(label == "Source" ? Icons.my_location_rounded : Icons.flag_rounded, size: 24),
        const SizedBox(width: 15),
        Expanded(
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: currentValue,
              isExpanded: true,
              items: areas.map((area) {
                return DropdownMenuItem<String>(
                  value: area,
                  child: Text(area, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.darkNavy)),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      
      ],
    );
  }

  // ------------------ ALERTS ------------------
  Widget _buildAlertsAndRecommendationsList(List<Map<String, dynamic>> alerts) {
    if (alerts.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text("No recent alerts for this category.", style: TextStyle(fontSize: 16, color: Colors.grey)),
        ),
      );
    }
    return Column(
      children: alerts.map((alert) {
        final sev = alert['severity'].toString().toLowerCase();
        return Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: _buildCombinedAlertRecommendationCard(
            alert['title'], alert['subtitle'], alert['icon'],
            currentLocation, timeAgo(alert['time']), sev,
            alert['recommendation'], severityColor(sev),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCombinedAlertRecommendationCard(
      String title, String subtitle, IconData leadingIcon,
      String location, String time, String severity,
      String recommendation, Color color) {
    return SoftContainer(
      baseColor: CustomColors.softBackground,
      borderRadius: 28.0,
      depth: 5.0,
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(leadingIcon, color: color, size: 24),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: CustomColors.darkNavy)),
                      const SizedBox(height: 4),
                      Text(subtitle, style: TextStyle(fontSize: 14, color: CustomColors.textSecondary)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.place, size: 14, color: AppColors.primaryTeal),
                          const SizedBox(width: 4),
                          Text(location, style: TextStyle(fontSize: 12, color: CustomColors.textSecondary, fontWeight: FontWeight.w500)),
                          const Spacer(),
                          Text(time, style: TextStyle(fontSize: 12, color: CustomColors.textSecondary)),
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(severity.toUpperCase(), style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: color)),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: CustomColors.softBackground,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              border: Border(top: BorderSide(color: CustomColors.softGrey, width: 0.5)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lightbulb_outline, size: 20, color: AppColors.primaryTeal),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Recommendation", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: CustomColors.darkNavy)),
                      const SizedBox(height: 4),
                      Text(recommendation, style: TextStyle(fontSize: 14, color: CustomColors.darkNavy.withOpacity(0.8))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ------------------ HEADER CARD ------------------
  Widget _buildGradientHeader(String tabName) {
    List<Color> gradientColors;
    IconData iconData;

    switch (tabName) {
      case "Water":
        gradientColors = [CustomColors.primaryTeal, CustomColors.softCyan];
        iconData = Icons.water_drop_rounded;
        break;
      case "Traffic":
        gradientColors = [const Color(0xFFF12727), const Color(0xFFDB9DA7)];
        iconData = Icons.traffic_rounded;
        break;
      case "Hygiene":
        gradientColors = [Colors.yellow.shade700, Colors.orange.shade500];
        iconData = Icons.clean_hands_rounded;
        break;
      default:
        gradientColors = [Colors.blue, Colors.purple];
        iconData = Icons.location_on_rounded;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: gradientColors.first.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tabName, style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
              const SizedBox(height: 5),
              Text("Overview for $currentLocation", style: const TextStyle(color: Colors.white70, fontSize: 16)),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), borderRadius: BorderRadius.circular(15)),
            child: Icon(iconData, color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }

  // ------------------ PREDICTION GRAPH ------------------
  Widget _buildPredictionGraph(String tabName) {
    return Container(
      height: 200,
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: CustomColors.whiteSurface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Center(
        child: Text(
          "Graph for $tabName: Clean Pastel Chart Placeholder",
          style: TextStyle(color: Colors.grey[500], fontStyle: FontStyle.italic, fontSize: 16),
        ),
      ),
    );
  }
}
