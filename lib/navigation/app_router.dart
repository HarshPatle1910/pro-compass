import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../components/app_top_bar.dart';
import '../data/settings/settings_repository.dart';
import '../l10n/app_localizations.dart';
import '../navigation/app_drawer.dart';
import '../theme/app_colors.dart';
import '../ui/compass/compass_screen.dart';
import '../ui/level/level_screen.dart';
import '../ui/weather/weather_screen.dart';
import '../ui/location/location_screen.dart';

/// Root shell with persistent Material 3 NavigationBar.
class AppRouter extends StatefulWidget {
  const AppRouter({super.key});

  @override
  State<AppRouter> createState() => _AppRouterState();
}

class _AppRouterState extends State<AppRouter>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  final Set<int> _visitedTabs = {0};

  static const List<String> _titles = [
    'Smart Compass',
    'Level',
    'Live Weather',
    'Live Location',
  ];

  static const List<({IconData icon, IconData activeIcon, String label})>
      _navItems = [
    (
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore,
      label: 'Compass',
    ),
    (
      icon: Icons.straighten_outlined,
      activeIcon: Icons.straighten,
      label: 'Level',
    ),
    (
      icon: Icons.cloud_outlined,
      activeIcon: Icons.cloud,
      label: 'Weather',
    ),
    (
      icon: Icons.location_on_outlined,
      activeIcon: Icons.location_on,
      label: 'Location',
    ),
  ];

  void _onTabTap(int index) {
    if (index == _currentIndex) return;
    if (context.read<SettingsRepository>().enableVibration) {
      HapticFeedback.selectionClick();
    }
    setState(() {
      _currentIndex = index;
      _visitedTabs.add(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final titles = [
      l10n?.titleSmartCompass ?? _titles[0],
      l10n?.titleLevel ?? _titles[1],
      l10n?.titleLiveWeather ?? _titles[2],
      l10n?.titleLiveLocation ?? _titles[3],
    ];
    final navLabels = [
      l10n?.navCompass ?? _navItems[0].label,
      l10n?.navLevel ?? _navItems[1].label,
      l10n?.navWeather ?? _navItems[2].label,
      l10n?.navLocation ?? _navItems[3].label,
    ];

    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      drawer: AppDrawer(
        selectedIndex: _currentIndex,
        onItemSelected: (i) {
          setState(() {
            _currentIndex = i;
            _visitedTabs.add(i);
          });
          Navigator.pop(context);
        },
      ),
      appBar: AppTopBar(
        title: titles[_currentIndex],
        onSettingsPressed: () => Navigator.pushNamed(context, '/settings'),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          const CompassScreen(),
          _visitedTabs.contains(1)
              ? const LevelScreen()
              : const SizedBox.shrink(),
          _visitedTabs.contains(2)
              ? const WeatherScreen()
              : const SizedBox.shrink(),
          _visitedTabs.contains(3)
              ? const LocationScreen()
              : const SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: _buildNavBar(navLabels),
    );
  }

  Widget _buildNavBar(List<String> labels) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.navBarBg,
        border: Border(
          top: BorderSide(
            color: AppColors.cyanAccent.withValues(alpha: 0.08),
            width: 0.5,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(_navItems.length, (i) {
              final item = _navItems[i];
              final isSelected = i == _currentIndex;
              return Expanded(
                child: _NavItem(
                  icon: item.icon,
                  activeIcon: item.activeIcon,
                  label: labels[i],
                  isSelected: isSelected,
                  onTap: () => _onTabTap(i),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

/// Animated bottom nav item with indicator pill.
class _NavItem extends StatefulWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;
  late Animation<double> _indicatorAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack),
    );
    _indicatorAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);

    if (widget.isSelected) _ctrl.value = 1.0;
  }

  @override
  void didUpdateWidget(_NavItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _ctrl.forward();
    } else if (!widget.isSelected && oldWidget.isSelected) {
      _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Indicator pill
          AnimatedBuilder(
            animation: _indicatorAnim,
            builder: (_, _) => Container(
              width: 40 * _indicatorAnim.value,
              height: 3,
              decoration: BoxDecoration(
                color: AppColors.navSelected
                    .withValues(alpha: _indicatorAnim.value),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 6),
          // Icon
          ScaleTransition(
            scale: _scaleAnim,
            child: Icon(
              widget.isSelected ? widget.activeIcon : widget.icon,
              size: 22,
              color: widget.isSelected
                  ? AppColors.navSelected
                  : AppColors.navUnselected,
            ),
          ),
          const SizedBox(height: 3),
          // Label
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontSize: 11,
              fontWeight:
                  widget.isSelected ? FontWeight.w600 : FontWeight.w400,
              color: widget.isSelected
                  ? AppColors.navSelected
                  : AppColors.navUnselected,
            ),
            child: Text(
              widget.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
