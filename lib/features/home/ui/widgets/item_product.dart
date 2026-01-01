import 'package:flutter/material.dart';
import 'package:groceries_app/core/helper/extension.dart';
import 'package:groceries_app/core/routing/routes.dart';
import 'package:groceries_app/core/theming/styles_app.dart';
import 'package:groceries_app/features/home/data/model/categories_model.dart';

class ItemProductCustom extends StatelessWidget {
  const ItemProductCustom({
    super.key,
    required this.item,
  });

  final CategoriesModel item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(Routes.detailsProductScreen);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      item.image!,
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text(
                    item.name!,
                    style: TextStyles.font14Black,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.quantity!,
                    style: TextStyles.font14Gray,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        item.price!,
                        style: TextStyles.font14MainBlue,
                      ),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 16,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
