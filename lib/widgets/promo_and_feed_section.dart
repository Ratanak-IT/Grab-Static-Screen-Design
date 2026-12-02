import 'package:material_ui/material_ui.dart';

/// Horizontally scrollable "Request Now" image and caption banners
class PromoAndFeedSection extends StatelessWidget {
  const PromoAndFeedSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double bannerWidth = MediaQuery.sizeOf(context).width * 0.82;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PromoImageCard(
                width: bannerWidth,
                header: 'Request Now',
                showArrow: true,
                imagePath: 'assets/images/request_now_locker.jpg',
                caption: 'Get a free GrabFood Locker at your building',
              ),
              const SizedBox(width: 12),
              _PromoImageCard(
                width: bannerWidth,
                header: 'Order Now',
                showArrow: false,
                imagePath: 'assets/images/order_now_promo.jpg',
                caption: 'Only 20% off today',
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _MerchantFeedCard(
                      imagePath: 'assets/images/pasta-corner.png',
                      isAd: true,
                      promoTag: 'Items or food you love...',
                      title: 'Pasta Corner - Bak Khaeng',
                      rating: '4.7',
                      distance: '2.2km',
                      categoryIcon: Icons.restaurant_rounded,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _MerchantFeedCard(
                      imagePath: 'assets/images/ai-cha.png',
                      promoTag: 'Get up to 1,000៛ off...',
                      title: 'Ai-Cha & Zhengda RUFA',
                      rating: '4.9',
                      distance: '3.5km',
                      categoryIcon: Icons.restaurant_rounded,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _MerchantFeedCard(
                      imagePath: 'assets/images/tube.png',
                      isAd: true,
                      promoTag: 'Get up to 1,000៛ off...',
                      title: 'Tube Coffee - Toul Kork',
                      rating: '4.8',
                      distance: '1.8km',
                      categoryIcon: Icons.restaurant_rounded,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _MerchantFeedCard(
                      imagePath: 'assets/images/lucky.png',
                      promoTag: '20% off delivery fee...',
                      title: 'Lucky Supermarket - Express',
                      rating: '5.0',
                      distance: '1.5km',
                      categoryIcon: Icons.shopping_basket_outlined,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PromoImageCard extends StatelessWidget {
  const _PromoImageCard({
    required this.width,
    required this.header,
    required this.showArrow,
    required this.imagePath,
    required this.caption,
  });

  final double width;
  final String header;
  final bool showArrow;
  final String imagePath;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                header,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1C1C1C),
                  letterSpacing: -0.3,
                ),
              ),
              if (showArrow) ...[
                const SizedBox(width: 6),
                Container(
                  width: 19,
                  height: 19,
                  decoration: const BoxDecoration(
                    color: Color(0xFFA4A4A4),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.white,
                    size: 15,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              imagePath,
              width: width,
              height: 172,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1C1C1C),
            ),
          ),
        ],
      ),
    );
  }
}

class _MerchantFeedCard extends StatelessWidget {
  const _MerchantFeedCard({
    required this.imagePath,
    required this.promoTag,
    required this.title,
    required this.rating,
    required this.distance,
    required this.categoryIcon,
    this.isAd = false,
  });

  final String imagePath;
  final String promoTag;
  final String title;
  final String rating;
  final String distance;
  final IconData categoryIcon;
  final bool isAd;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEAEAEA)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: 1.08,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
                  child: Image.asset(imagePath, fit: BoxFit.contain),
                ),
                if (isAd)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xBF222222),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Ad',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  left: 0,
                  right: 10,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF37A08),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                    ),
                    child: Text(
                      promoTag,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 9, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 35,
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1C1C1C),
                      height: 1.25,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFF5B400),
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B6B6B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Icon(
                      categoryIcon,
                      color: const Color(0xFF6B6B6B),
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      distance,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B6B6B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
