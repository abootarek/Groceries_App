import 'package:flutter/material.dart';
import 'package:groceries_app/features/home/data/model/categories_model.dart';
import 'package:groceries_app/features/home/ui/widgets/item_product.dart';

class GridViewBuilder extends StatelessWidget {
  GridViewBuilder({super.key});

  final List<CategoriesModel> categoriesItems = [
    CategoriesModel(
        name: 'Vegetables',
        image: 'assets/image/image1.jpg',
        price: '\$4.99',
        quantity: '1 kg'),
    CategoriesModel(
        name: 'Fruits',
        image: 'assets/image/image2.jpg',
        price: '\$3.99',
        quantity: '1 kg'),
    CategoriesModel(
        name: 'Dairy',
        image: 'assets/image/image3.jpg',
        price: '\$2.99',
        quantity: '1 L'),
    CategoriesModel(
        name: 'Bakery',
        image: 'assets/image/image5.jpg',
        price: '\$5.49',
        quantity: '1 pc'),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true, // يخلي الـ GridView ياخد حجم المحتوى فقط
      physics:
          const NeverScrollableScrollPhysics(), // عدم السماح بالتمرير الداخلي
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8, // لضبط ارتفاع العناصر بشكل جيد
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: categoriesItems.length,
      itemBuilder: (context, index) {
        final item = categoriesItems[index];
        return ItemProductCustom(item: item);
      },
    );
  }
}
