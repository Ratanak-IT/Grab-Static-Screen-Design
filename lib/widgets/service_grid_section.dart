import 'package:material_ui/material_ui.dart';

/// Horizontally scrollable 2-row service icons grid, animated page dot
/// indicator, and static quick action cards.
class ServiceGridSection extends StatefulWidget {
  const ServiceGridSection({super.key});

  @override
  State<ServiceGridSection> createState() => _ServiceGridSectionState();
}

class _ServiceGridSectionState extends State<ServiceGridSection> {
  final ScrollController _scrollController = ScrollController();
  bool _isSecondPage = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final double maxExtent = _scrollController.position.maxScrollExtent;
    final bool nextPage =
        maxExtent > 0 && _scrollController.offset > maxExtent * 0.45;
    if (nextPage != _isSecondPage) {
      setState(() {
        _isSecondPage = nextPage;
      });
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double colWidth = (MediaQuery.sizeOf(context).width - 20) / 5.32;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(10, 14, 10, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ServiceColumn(
                width: colWidth,
                top: const _ServiceIconTile(
                  label: 'Food',
                  icon: Icons.lunch_dining_rounded,
                  iconColor: Color(0xFFD97706),
                  bgColor: Color(0xFFFFF4E0),
                ),
                bottom: const _ServiceIconTile(
                  label: 'Transport',
                  icon: Icons.electric_rickshaw_rounded,
                  iconColor: Color(0xFF0B6E36),
                  bgColor: Color(0xFFE7F7EE),
                ),
              ),
              _ServiceColumn(
                width: colWidth,
                top: const _ServiceIconTile(
                  label: 'Express',
                  icon: Icons.inventory_2_rounded,
                  iconColor: Color(0xFFE69138),
                  bgColor: Color(0xFFFFF3E6),
                ),
                bottom: const _ServiceIconTile(
                  label: 'Mall',
                  icon: Icons.local_mall_rounded,
                  iconColor: Color(0xFF4B5563),
                  bgColor: Color(0xFFF3F4F6),
                ),
              ),
              _ServiceColumn(
                width: colWidth,
                top: const _ServiceIconTile(
                  label: 'Mart',
                  icon: Icons.shopping_basket_rounded,
                  iconColor: Color(0xFF00B14F),
                  bgColor: Color(0xFFE9F8EF),
                ),
                bottom: const _ServiceIconTile(
                  label: 'GoNow',
                  icon: Icons.electric_rickshaw_rounded,
                  iconColor: Color(0xFF00B14F),
                  bgColor: Color(0xFFEAF8F0),
                ),
              ),
              _ServiceColumn(
                width: colWidth,
                top: const _ServiceIconTile(
                  label: 'Nham24',
                  icon: Icons.two_wheeler_rounded,
                  iconColor: Colors.white,
                  bgColor: Color(0xFF2EC8C6),
                  isCircle: true,
                ),
                bottom: const _ServiceIconTile(
                  label: 'Ride later',
                  icon: Icons.directions_car_rounded,
                  iconColor: Color(0xFF00B14F),
                  bgColor: Color(0xFFE8F7EE),
                ),
              ),
              _ServiceColumn(
                width: colWidth,
                top: const _ServiceIconTile(
                  label: 'Car',
                  icon: Icons.directions_car_filled_rounded,
                  iconColor: Color(0xFF00B14F),
                  bgColor: Color(0xFFE9F8EF),
                ),
                bottom: const _ServiceIconTile(
                  label: 'TukTuk',
                  icon: Icons.electric_rickshaw_rounded,
                  iconColor: Color(0xFF0A5C2B),
                  bgColor: Color(0xFFE6F4EC),
                ),
              ),
              _ServiceColumn(
                width: colWidth,
                top: const _ServiceIconTile(
                  label: 'Bike',
                  icon: Icons.moped_rounded,
                  iconColor: Color(0xFF00B14F),
                  bgColor: Color(0xFFE9F8EF),
                ),
                bottom: const _ServiceIconTile(
                  label: 'Gifts',
                  icon: Icons.card_giftcard_rounded,
                  iconColor: Color(0xFF00B14F),
                  bgColor: Color(0xFFFFF8E1),
                ),
              ),
              _ServiceColumn(
                width: colWidth,
                top: const _ServiceIconTile(
                  label: 'Hotels',
                  icon: Icons.hotel_rounded,
                  iconColor: Color(0xFF0284C7),
                  bgColor: Color(0xFFEBF7FE),
                ),
                bottom: const _ServiceIconTile(
                  label: 'More',
                  icon: Icons.grid_view_rounded,
                  iconColor: Color(0xFF4B5563),
                  bgColor: Color(0xFFF3F4F6),
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _isSecondPage ? 4 : 16,
              height: 3.5,
              decoration: BoxDecoration(
                color: _isSecondPage
                    ? const Color(0xFFBDBDBD)
                    : const Color(0xFF1C1C1C),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _isSecondPage ? 16 : 4,
              height: 3.5,
              decoration: BoxDecoration(
                color: _isSecondPage
                    ? const Color(0xFF1C1C1C)
                    : const Color(0xFFBDBDBD),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
          child: Row(
            children: [
              Expanded(
                child: _QuickActionCard(
                  subtitle: 'View',
                  title: 'ABA PAY',
                  trailing: Image.asset(
                    'assets/images/aba-pay.png',
                    width: 32,
                    height: 32,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: _QuickActionCard(
                  subtitle: 'Schedule',
                  title: 'Ride to airport',
                  trailing: _CalendarIconBox(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ServiceColumn extends StatelessWidget {
  const _ServiceColumn({
    required this.width,
    required this.top,
    required this.bottom,
  });

  final double width;
  final Widget top;
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(children: [top, const SizedBox(height: 12), bottom]),
    );
  }
}

class _ServiceIconTile extends StatelessWidget {
  const _ServiceIconTile({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    this.isCircle = false,
  });

  final String label;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final bool isCircle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: bgColor,
            shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: isCircle ? null : BorderRadius.circular(16),
          ),
          child: Icon(icon, size: 27, color: iconColor),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1C1C1C),
            letterSpacing: -0.1,
          ),
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.subtitle,
    required this.title,
    required this.trailing,
  });

  final String subtitle;
  final String title;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEAEAEA)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF6B6B6B),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1C1C1C),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          trailing,
        ],
      ),
    );
  }
}

class _CalendarIconBox extends StatelessWidget {
  const _CalendarIconBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8F9),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFEAEAEA)),
      ),
      child: const Icon(
        Icons.calendar_today_rounded,
        color: Color(0xFF2A8291),
        size: 18,
      ),
    );
  }
}
