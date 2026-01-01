import 'package:flutter/material.dart';
import 'package:groceries_app/features/home/data/model/banner_model.dart';

class BannerCustom extends StatelessWidget {
  const BannerCustom({
    super.key,
    required PageController pageController,
    required this.bannerItems,
  }) : _pageController = pageController;

  final PageController _pageController;
  final List<BannerModel> bannerItems;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110, // ارتفاع مناسب للبانر
      child: PageView.builder(
        controller: _pageController,
        itemCount: bannerItems.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final item = bannerItems[index];
          return AnimatedBuilder(
            animation: _pageController,
            builder: (context, child) {
              double scale = 1.0;
              if (_pageController.position.haveDimensions) {
                scale = (_pageController.page! - index).abs();
                scale = (1 - (scale * 0.2)).clamp(0.8, 1.0);
              }
              return Transform.scale(
                scale: scale,
                child: child,
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: AssetImage(item.image!),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Container(
                margin: const EdgeInsets.all(0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.5),
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                padding: const EdgeInsets.all(10),
                alignment: Alignment.bottomLeft,
                child: Text(
                  item.title!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        blurRadius: 6,
                        color: Colors.black,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
