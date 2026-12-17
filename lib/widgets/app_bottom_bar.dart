import 'package:flutter/material.dart';

class AppTab {
  final IconData icon;
  final String title;

  /// Shown as a red count on the icon when above zero.
  final int badgeCount;

  const AppTab({required this.icon, required this.title, this.badgeCount = 0});
}

/// Bottom bar: the tabs, with the selected one showing its title on a teal
/// pill, and a menu button that opens the Scaffold's end drawer.
class AppBottomBar extends StatelessWidget {
  final List<AppTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  const AppBottomBar({Key? key, required this.tabs, required this.selectedIndex, required this.onTabSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: const [BoxShadow(color: Colors.black12, offset: Offset(0, -1), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (int i = 0; i < tabs.length; i++)
                  _TabButton(tab: tabs[i], selected: i == selectedIndex, onTap: () => onTabSelected(i)),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.menu, color: scheme.onSurface),
            tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
            onPressed: () => Scaffold.of(context).openEndDrawer(),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  static const Color _tabColor = Color(0xff6AE0D9);
  static const Duration _duration = Duration(milliseconds: 300);

  final AppTab tab;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({required this.tab, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color color = selected ? _tabColor : scheme.onSurface;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.0),
      child: AnimatedContainer(
        duration: _duration,
        padding: const EdgeInsets.fromLTRB(15.0, 7.0, 15.0, 7.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          gradient: LinearGradient(
            colors: selected
                ? [_tabColor.withValues(alpha: 0.5), _tabColor.withValues(alpha: 0.2)]
                : [_tabColor.withValues(alpha: 0.0), _tabColor.withValues(alpha: 0.0)],
            stops: const [0.0, 0.7],
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Badge(count: tab.badgeCount, borderColor: scheme.surfaceContainerLowest, child: Icon(tab.icon, color: color)),
            AnimatedSize(
              duration: _duration,
              curve: Curves.easeOut,
              child: selected
                  ? Padding(
                      padding: const EdgeInsets.only(left: 11.0),
                      child: Text(tab.title, maxLines: 1, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

/// [child] with a small red count on its top-right corner when [count] > 0.
class _Badge extends StatelessWidget {
  final int count;
  final Color borderColor;
  final Widget child;

  const _Badge({required this.count, required this.borderColor, required this.child});

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return child;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: -7.0,
          right: -10.0,
          child: Container(
            constraints: const BoxConstraints(minWidth: 20.0, minHeight: 20.0),
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xffE5484D),
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(color: borderColor, width: 2.0),
            ),
            child: Text(
              count > 99 ? '99+' : '$count',
              style: const TextStyle(color: Colors.white, fontSize: 10.0, fontWeight: FontWeight.w700, height: 1.0),
            ),
          ),
        ),
      ],
    );
  }
}
