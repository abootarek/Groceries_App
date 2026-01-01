import 'package:flutter/material.dart';
import 'package:groceries_app/core/helper/spacing.dart';
import 'package:groceries_app/core/theming/styles_app.dart';
import 'package:groceries_app/core/theming/colors_app.dart';
import 'package:groceries_app/features/home/data/model/banner_model.dart';
import 'package:groceries_app/features/home/ui/widgets/banner_custom.dart';
import 'package:groceries_app/features/home/ui/widgets/grid_view_builder.dart';
import 'package:groceries_app/features/home/ui/widgets/search_text_form.dart';
import 'package:groceries_app/features/home/ui/widgets/top_content_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  int _currentIndex = 0;

  final List<BannerModel> bannerItems = [
    BannerModel(image: 'assets/image/image1.jpg', title: 'Fresh Vegetables'),
    BannerModel(image: 'assets/image/image2.jpg', title: 'Fresh Fruits'),
    BannerModel(image: 'assets/image/image3.jpg', title: 'Dairy Products'),
  ];

  @override
  void initState() {
    super.initState();
    // Auto page slider
    Future.delayed(const Duration(seconds: 3), _autoSlide);
  }

  void _autoSlide() {
    if (_pageController.hasClients) {
      int nextPage = _currentIndex + 1;
      if (nextPage >= bannerItems.length) nextPage = 0;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentIndex = nextPage;
      });
      Future.delayed(const Duration(seconds: 3), _autoSlide);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorsApp.mistyGrey,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding, vertical: verticalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopContentPage(),
                verticalSpace(20),
                SearchTextForm(),
                verticalSpace(20),
                BannerCustom(
                    pageController: _pageController, bannerItems: bannerItems),
                verticalSpace(20),
                Text(
                  'Categories',
                  style: TextStyles.font18DarkBlack,
                ),
                // GridView
                verticalSpace(20),
                GridViewBuilder(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
