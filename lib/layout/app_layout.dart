import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../screens/dashboard_screen.dart';
import '../screens/queries_screen.dart';
import '../screens/daily_log_screen.dart';
import '../screens/availability_screen.dart';
import '../screens/alerts_screen.dart';
import '../screens/identity_screen.dart';

class AppLayout extends StatefulWidget {
  const AppLayout({super.key});

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const QueriesScreen(),
    const DailyLogScreen(),
    const AvailabilityScreen(),
    const AlertsScreen(),
    const IdentityScreen(),
  ];

  final List<NavigationRailDestination> _navRailDestinations = const [
    NavigationRailDestination(
      icon: Icon(Icons.dashboard_outlined),
      selectedIcon: Icon(Icons.dashboard),
      label: Text('Métricas BI'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.search_outlined),
      selectedIcon: Icon(Icons.search),
      label: Text('Consultas'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.edit_document),
      selectedIcon: Icon(Icons.edit_document),
      label: Text('Constancia'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.event_available_outlined),
      selectedIcon: Icon(Icons.event_available),
      label: Text('Disponibilidad'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.warning_amber_outlined),
      selectedIcon: Icon(Icons.warning),
      label: Text('Alertas'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.admin_panel_settings_outlined),
      selectedIcon: Icon(Icons.admin_panel_settings),
      label: Text('Identidad'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.energy_savings_leaf, color: AppTheme.accentYellow),
            const SizedBox(width: 8),
            const Text('Ministerio de Minas y Energía'),
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 800) {
            // Web Layout (Sidebar)
            return Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (int index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  backgroundColor: AppTheme.pureWhite,
                  indicatorColor: AppTheme.primaryBlue.withOpacity(0.1),
                  selectedIconTheme: const IconThemeData(color: AppTheme.primaryBlue),
                  unselectedIconTheme: const IconThemeData(color: AppTheme.textLight),
                  extended: constraints.maxWidth >= 1000,
                  destinations: _navRailDestinations,
                ),
                const VerticalDivider(thickness: 1, width: 1),
                Expanded(
                  child: Container(
                    color: AppTheme.backgroundWhite,
                    child: _screens[_selectedIndex],
                  ),
                ),
              ],
            );
          } else {
            // Mobile Layout
            return Container(
              color: AppTheme.backgroundWhite,
              child: _screens[_selectedIndex],
            );
          }
        },
      ),
      bottomNavigationBar: MediaQuery.of(context).size.width < 800
          ? BottomNavigationBar(
              currentIndex: _selectedIndex >= 3 ? 0 : _selectedIndex, // Quick fix for demo, should use drawer or scrolling nav ideally
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              selectedItemColor: AppTheme.primaryBlue,
              unselectedItemColor: AppTheme.textLight,
              showUnselectedLabels: true,
              items: _navRailDestinations.take(3).map((e) => BottomNavigationBarItem(
                    icon: e.icon,
                    label: (e.label as Text).data,
                  )).toList(),
            )
          : null,
      drawer: MediaQuery.of(context).size.width < 800
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.energy_savings_leaf, color: AppTheme.accentYellow, size: 48),
                        SizedBox(height: 16),
                        Text(
                          'MME Dashboard',
                          style: TextStyle(color: AppTheme.pureWhite, fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  for (int i = 0; i < _navRailDestinations.length; i++)
                    ListTile(
                      leading: _navRailDestinations[i].icon,
                      title: _navRailDestinations[i].label,
                      selected: _selectedIndex == i,
                      selectedColor: AppTheme.primaryBlue,
                      onTap: () {
                        setState(() { _selectedIndex = i; });
                        Navigator.pop(context);
                      },
                    ),
                ],
              ),
            )
          : null,
    );
  }
}
