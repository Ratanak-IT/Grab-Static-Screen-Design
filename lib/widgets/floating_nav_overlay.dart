import 'package:material_ui/material_ui.dart';

/// Static floating bag button and 5-tab bottom navigation bar that slide
/// out of view when scrolling down.
class FloatingNavOverlay extends StatelessWidget {
  const FloatingNavOverlay({super.key, required this.isVisible});

  static const double navBarHeight = 60.0;

  final bool isVisible;

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return Stack(
      children: [
        Positioned(
          right: 16,
          bottom: navBarHeight + bottomInset + 14,
          child: IgnorePointer(
            ignoring: !isVisible,
            child: AnimatedSlide(
              offset: isVisible ? Offset.zero : const Offset(0, 1.8),
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              child: AnimatedOpacity(
                opacity: isVisible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 180),
                child: const _FloatingBagIcon(),
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: IgnorePointer(
            ignoring: !isVisible,
            child: AnimatedSlide(
              offset: isVisible ? Offset.zero : const Offset(0, 1.0),
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              child: AnimatedOpacity(
                opacity: isVisible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 180),
                child: const _StaticBottomNavBar(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FloatingBagIcon extends StatelessWidget {
  const _FloatingBagIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEAEAEA)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(
              Icons.shopping_bag_outlined,
              color: Color(0xFF424242),
              size: 26,
            ),
            Positioned(
              top: -1,
              right: -2,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFFE53935),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StaticBottomNavBar extends StatelessWidget {
  const _StaticBottomNavBar();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(color: Color(0xFFEEEEEE), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: const SafeArea(
        top: false,
        child: SizedBox(
          height: FloatingNavOverlay.navBarHeight,
          child: Row(
            children: [
              Expanded(
                child: _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  isActive: true,
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.explore_outlined,
                  label: 'Moments',
                  showDot: true,
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.account_balance_wallet_outlined,
                  label: 'Payment',
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.receipt_long_outlined,
                  label: 'Activity',
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.chat_outlined,
                  label: 'Messages',
                  badgeText: '2',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.isActive = false,
    this.showDot = false,
    this.badgeText,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final bool showDot;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    final Color color = isActive
        ? const Color(0xFF00B14F)
        : const Color(0xFF616161);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, color: color, size: 25),
            if (showDot)
              Positioned(
                top: -2,
                right: -4,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE53935),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            if (badgeText != null)
              Positioned(
                top: -4,
                right: -7,
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: const BoxDecoration(
                    color: Color(0xFFE53935),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      badgeText!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        height: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
