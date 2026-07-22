import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rent_easy/l10n/app_localizations.dart';
import 'package:rent_easy/providers/app_provider.dart';
import 'package:rent_easy/screens/owner/add_property_screen.dart';
import 'package:rent_easy/screens/owner/owner_visits_screen.dart';
import 'package:rent_easy/screens/owner/owner_agreements_screen.dart';
import 'package:rent_easy/screens/shared/document_verification_screen.dart';
import 'package:rent_easy/screens/shared/support_screen.dart';
import 'package:rent_easy/screens/shared/language_selection_screen.dart';
import 'package:rent_easy/screens/auth/role_selection_screen.dart';
import 'package:rent_easy/screens/shared/notification_center_screen.dart';

class OwnerDashboard extends StatefulWidget {
  const OwnerDashboard({super.key});

  @override
  State<OwnerDashboard> createState() => _OwnerDashboardState();
}

class _OwnerDashboardState extends State<OwnerDashboard> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Fetch initial user data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppProvider>(context, listen: false).fetchUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Widget> children = [
      const _MyPropertiesTab(),
      const OwnerVisitsScreen(),
      const OwnerAgreementsScreen(),
      const _OwnerProfileTab(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: children,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: theme.colorScheme.tertiary, // Orange/Rose for owner
        unselectedItemColor: Colors.grey.shade500,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_work_rounded), label: "My Houses"),
          BottomNavigationBarItem(icon: Icon(Icons.today_rounded), label: "Visits"),
          BottomNavigationBarItem(icon: Icon(Icons.gavel_rounded), label: "Leases"),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Profile"),
        ],
      ),
    );
  }
}

// 1. My Properties Tab with Owner Analytics
class _MyPropertiesTab extends StatefulWidget {
  const _MyPropertiesTab();

  @override
  State<_MyPropertiesTab> createState() => _MyPropertiesTabState();
}

class _MyPropertiesTabState extends State<_MyPropertiesTab> {
  int _selectedChartIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<AppProvider>(context);
    final l10n = AppLocalizations.of(context)!;

    // Filter properties listed by this owner
    final myProperties = provider.properties
        .where((prop) => prop.ownerId == provider.currentUser?.id)
        .toList();

    // Dynamically calculate stats
    final activeListings = myProperties.length;
    
    final pendingVisits = provider.visits.where((v) {
      try {
        final p = provider.properties.firstWhere((prop) => prop.id == v.propertyId);
        return p.ownerId == provider.currentUser?.id && v.status == 'pending';
      } catch (_) {
        return false;
      }
    }).length;

    final activeLeases = provider.agreements.where((a) {
      return a.ownerId == provider.currentUser?.id && a.status == 'active';
    }).length;

    double totalEarnings = 0.0;
    for (var a in provider.agreements) {
      if (a.ownerId == provider.currentUser?.id && a.status == 'active') {
        totalEarnings += a.rentAmount;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.ownerDashboardTitle, style: TextStyle(color: theme.colorScheme.tertiary)),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_rounded, color: theme.colorScheme.tertiary),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const NotificationCenterScreen()),
                  );
                },
              ),
              if (provider.unreadNotificationsCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${provider.unreadNotificationsCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Analytics Grid
            Text(
              "Property Analytics",
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _buildStatCard(
                  theme,
                  l10n.totalEarnings,
                  "₹${totalEarnings.toStringAsFixed(0)}",
                  Icons.currency_rupee,
                  Colors.green,
                ),
                _buildStatCard(
                  theme,
                  l10n.activeListings,
                  "$activeListings",
                  Icons.home_rounded,
                  theme.colorScheme.tertiary,
                ),
                _buildStatCard(
                  theme,
                  l10n.pendingVisits,
                  "$pendingVisits",
                  Icons.today_rounded,
                  Colors.orange,
                ),
                _buildStatCard(
                  theme,
                  l10n.activeLeases,
                  "$activeLeases",
                  Icons.gavel_rounded,
                  Colors.indigo,
                ),
              ],
            ),

            // Analytics Visualization Card
            _buildChartCard(theme),
            const SizedBox(height: 28),

            // My Listings Title Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "My House Listings",
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const AddPropertyScreen()),
                    );
                  },
                  child: Text(
                    "+ Add House",
                    style: TextStyle(color: theme.colorScheme.tertiary, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Listings List
            myProperties.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40.0),
                      child: Column(
                        children: [
                          Icon(Icons.home_work_rounded, size: 48, color: Colors.grey.shade300),
                          const SizedBox(height: 12),
                          const Text("No houses listed yet.", style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: myProperties.length,
                    itemBuilder: (context, index) {
                      final prop = myProperties[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              prop.images[0],
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                width: 80,
                                height: 80,
                                color: Colors.grey.shade200,
                                child: const Icon(Icons.image_not_supported_rounded),
                              ),
                            ),
                          ),
                          title: Text(prop.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.location_on_rounded, size: 14, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      prop.location,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "₹${prop.price.toStringAsFixed(0)}/month",
                                style: TextStyle(
                                  color: theme.colorScheme.tertiary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              "Listed",
                              style: TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: theme.colorScheme.tertiary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add_rounded),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddPropertyScreen()),
          );
        },
      ),
    );
  }

  Widget _buildChartCard(ThemeData theme) {
    final isRevenue = _selectedChartIndex == 0;
    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isRevenue ? "Monthly Revenue (INR)" : "Weekly Inquiries",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              // Segmented selector
              Container(
                height: 36,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    _buildToggleBtn("Revenue", 0, theme),
                    _buildToggleBtn("Inquiries", 1, theme),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Chart box
          SizedBox(
            height: 180,
            width: double.infinity,
            child: CustomPaint(
              painter: isRevenue
                  ? _RevenueChartPainter(
                      data: [15, 25, 38, 32, 45, 66], // in thousands
                      labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun"],
                      primaryColor: theme.colorScheme.tertiary,
                      gridColor: Colors.grey.shade200,
                      isDark: theme.brightness == Brightness.dark,
                    )
                  : _InquiriesChartPainter(
                      data: [4, 8, 15, 10, 12, 18],
                      labels: ["W1", "W2", "W3", "W4", "W5", "W6"],
                      barColor: theme.colorScheme.primary,
                      gridColor: Colors.grey.shade200,
                      isDark: theme.brightness == Brightness.dark,
                    ),
            ),
          ),
          const SizedBox(height: 12),
          // Description line
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isRevenue ? Icons.trending_up_rounded : Icons.people_outline_rounded,
                size: 14,
                color: isRevenue ? Colors.green : theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Text(
                isRevenue ? "Earnings up by 25% this month" : "High tenant engagement observed",
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToggleBtn(String label, int index, ThemeData theme) {
    final isSelected = _selectedChartIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedChartIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                  )
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? theme.colorScheme.tertiary : Colors.grey.shade600,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(ThemeData theme, String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12, fontWeight: FontWeight.bold),
              ),
              Icon(icon, color: color, size: 20),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

// 4. Owner Profile Tab
class _OwnerProfileTab extends StatelessWidget {
  const _OwnerProfileTab();

  void _showThemeSelector(BuildContext context, AppProvider provider) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Select App Theme",
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildThemeOption(context, provider, ThemeMode.light, "Light Mode", Icons.light_mode_rounded, Colors.orange),
              const SizedBox(height: 12),
              _buildThemeOption(context, provider, ThemeMode.dark, "Dark Mode", Icons.dark_mode_rounded, Colors.purple),
              const SizedBox(height: 12),
              _buildThemeOption(context, provider, ThemeMode.system, "System Default", Icons.settings_brightness_rounded, Colors.blue),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  Widget _buildThemeOption(BuildContext context, AppProvider provider, ThemeMode mode, String label, IconData icon, Color color) {
    final isSelected = provider.themeMode == mode;
    final theme = Theme.of(context);
    return InkWell(
      onTap: () {
        provider.changeThemeMode(mode);
        Navigator.pop(context);
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.primary.withValues(alpha: 0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? theme.colorScheme.primary : color, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 16,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<AppProvider>(context);
    final l10n = AppLocalizations.of(context)!;
    final user = provider.currentUser!;

    String getThemeLabel(ThemeMode mode) {
      switch (mode) {
        case ThemeMode.light:
          return "Light";
        case ThemeMode.dark:
          return "Dark";
        case ThemeMode.system:
          return "System Default";
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Owner Profile")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Owner Meta Header
            Row(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundImage: user.profileImageUrl.isNotEmpty ? NetworkImage(user.profileImageUrl) : null,
                  child: user.profileImageUrl.isEmpty ? const Icon(Icons.person, size: 36) : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        user.email,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.tertiary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "PROPERTY OWNER",
                          style: TextStyle(color: theme.colorScheme.tertiary, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 36),

            // Profile Settings List
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.gpp_good_rounded, color: Colors.green),
                    title: Text(l10n.documentVerificationTitle),
                    subtitle: Text("Status: ${provider.verificationStatus.toUpperCase()}"),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const DocumentVerificationScreen()),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.language_rounded, color: Colors.blue),
                    title: Text(l10n.selectLanguage),
                    subtitle: Text("Active: ${provider.locale.languageCode.toUpperCase()}"),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const LanguageSelectionScreen(isFromSettings: true)),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.color_lens_rounded, color: Colors.purple),
                    title: const Text("App Theme"),
                    subtitle: Text("Theme: ${getThemeLabel(provider.themeMode)}"),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _showThemeSelector(context, provider),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.support_agent_rounded, color: Colors.indigo),
                    title: Text(l10n.supportTitle),
                    subtitle: const Text("FAQs & support live chat"),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const SupportScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Logout Button
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red, width: 1.5),
              ),
              onPressed: () async {
                await provider.logout();
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const RoleSelectionScreen()),
                    (route) => false,
                  );
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.logout_rounded, size: 20),
                  const SizedBox(width: 8),
                  Text(l10n.logOut),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RevenueChartPainter extends CustomPainter {
  final List<double> data; // values in thousands
  final List<String> labels;
  final Color primaryColor;
  final Color gridColor;
  final bool isDark;

  _RevenueChartPainter({
    required this.data,
    required this.labels,
    required this.primaryColor,
    required this.gridColor,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = primaryColor
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..style = PaintingStyle.fill;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    // Draw horizontal grid lines
    const gridLines = 4;
    const maxVal = 70.0;
    final rowHeight = size.height / gridLines;

    for (int i = 0; i <= gridLines; i++) {
      final y = size.height - (i * rowHeight);
      canvas.drawLine(Offset(35, y), Offset(size.width, y), gridPaint);

      // Draw grid values
      final gridVal = (i * (maxVal / gridLines)).round();
      textPainter.text = TextSpan(
        text: "₹${gridVal}k",
        style: TextStyle(color: isDark ? Colors.white60 : Colors.black45, fontSize: 10),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(0, y - 6));
    }

    // Map data points
    final widthStep = (size.width - 45) / (data.length - 1);
    final points = <Offset>[];

    for (int i = 0; i < data.length; i++) {
      final x = 35 + (i * widthStep);
      final y = size.height - (data[i] / maxVal * size.height);
      points.add(Offset(x, y));
    }

    // Draw gradient area underneath
    final fillPath = Path()
      ..moveTo(points.first.dx, size.height)
      ..lineTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      fillPath.lineTo(points[i].dx, points[i].dy);
    }
    fillPath.lineTo(points.last.dx, size.height);
    fillPath.close();

    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        primaryColor.withValues(alpha: 0.35),
        primaryColor.withValues(alpha: 0.0),
      ],
    );
    fillPaint.shader = gradient.createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);

    // Draw line
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      linePath.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(linePath, paint);

    // Draw dots and X-axis labels
    for (int i = 0; i < points.length; i++) {
      final pt = points[i];
      
      // Draw outer circle
      canvas.drawCircle(pt, 5, Paint()..color = Colors.white..style = PaintingStyle.fill);
      canvas.drawCircle(pt, 4, Paint()..color = primaryColor..style = PaintingStyle.fill);

      // Label
      textPainter.text = TextSpan(
        text: labels[i],
        style: TextStyle(color: isDark ? Colors.white60 : Colors.black45, fontSize: 10, fontWeight: FontWeight.bold),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(pt.dx - (textPainter.width / 2), size.height + 4));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _InquiriesChartPainter extends CustomPainter {
  final List<double> data;
  final List<String> labels;
  final Color barColor;
  final Color gridColor;
  final bool isDark;

  _InquiriesChartPainter({
    required this.data,
    required this.labels,
    required this.barColor,
    required this.gridColor,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final barPaint = Paint()..style = PaintingStyle.fill;
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    // Draw grid lines
    const gridLines = 4;
    const maxVal = 20.0;
    final rowHeight = size.height / gridLines;

    for (int i = 0; i <= gridLines; i++) {
      final y = size.height - (i * rowHeight);
      canvas.drawLine(Offset(30, y), Offset(size.width, y), gridPaint);

      // Draw values
      final gridVal = (i * (maxVal / gridLines)).round();
      textPainter.text = TextSpan(
        text: "$gridVal",
        style: TextStyle(color: isDark ? Colors.white60 : Colors.black45, fontSize: 10),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(0, y - 6));
    }

    // Draw Bars
    final numBars = data.length;
    final chartWidth = size.width - 40;
    final barWidth = chartWidth / numBars * 0.45;
    final step = chartWidth / numBars;

    for (int i = 0; i < numBars; i++) {
      final val = data[i];
      final barHeight = val / maxVal * size.height;
      final x = 30 + (i * step) + (step / 2) - (barWidth / 2);
      final y = size.height - barHeight;

      // Gradient for bar
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, barWidth, barHeight),
        const Radius.circular(6),
      );

      final barGradient = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          barColor,
          barColor.withValues(alpha: 0.65),
        ],
      );

      barPaint.shader = barGradient.createShader(Rect.fromLTWH(x, y, barWidth, barHeight));
      canvas.drawRRect(rect, barPaint);

      // Value label on top of bar
      textPainter.text = TextSpan(
        text: "${val.round()}",
        style: TextStyle(color: isDark ? Colors.white70 : Colors.black87, fontSize: 9, fontWeight: FontWeight.bold),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(x + (barWidth / 2) - (textPainter.width / 2), y - 14));

      // X Label
      textPainter.text = TextSpan(
        text: labels[i],
        style: TextStyle(color: isDark ? Colors.white60 : Colors.black45, fontSize: 10, fontWeight: FontWeight.bold),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(x + (barWidth / 2) - (textPainter.width / 2), size.height + 4));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
