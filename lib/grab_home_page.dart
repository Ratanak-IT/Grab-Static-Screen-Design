import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import 'widgets/floating_nav_overlay.dart';
import 'widgets/promo_and_feed_section.dart';
import 'widgets/service_grid_section.dart';
import 'widgets/top_search_header.dart';

/// Static Grab Home UI that hides the bottom navigation bar and floating
/// bag button when scrolling down, and reveals them when scrolling up.
class GrabHomePage extends StatefulWidget {
  const GrabHomePage({super.key});

  @override
  State<GrabHomePage> createState() => _GrabHomePageState();
}

class _GrabHomePageState extends State<GrabHomePage> {
  final ValueNotifier<bool> _showFloatingChrome = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _showFloatingChrome.dispose();
    super.dispose();
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;

    final ScrollMetrics metrics = notification.metrics;
    if (metrics.pixels <= 4.0) {
      _setChromeVisible(true);
      return false;
    }

    if (notification is UserScrollNotification) {
      if (notification.direction == ScrollDirection.reverse) {
        _setChromeVisible(false);
      } else if (notification.direction == ScrollDirection.forward) {
        _setChromeVisible(true);
      }
    } else if (notification is ScrollUpdateNotification) {
      final double? delta = notification.scrollDelta;
      if (delta == null) return false;
      if (metrics.pixels >= metrics.maxScrollExtent && delta < 0) {
        return false;
      }
      if (delta > 6.0) {
        _setChromeVisible(false);
      } else if (delta < -6.0) {
        _setChromeVisible(true);
      }
    }
    return false;
  }

  void _setChromeVisible(bool visible) {
    if (_showFloatingChrome.value != visible) {
      _showFloatingChrome.value = visible;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double bottomClearance =
        FloatingNavOverlay.navBarHeight +
        MediaQuery.paddingOf(context).bottom +
        24;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          NotificationListener<ScrollNotification>(
            onNotification: _onScrollNotification,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                const TopSearchHeader(),
                const SliverToBoxAdapter(child: ServiceGridSection()),
                const SliverToBoxAdapter(child: PromoAndFeedSection()),
                SliverToBoxAdapter(child: SizedBox(height: bottomClearance)),
              ],
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: _showFloatingChrome,
            builder: (BuildContext context, bool isVisible, _) {
              return FloatingNavOverlay(isVisible: isVisible);
            },
          ),
        ],
      ),
    );
  }
}
