import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/widgets/adv_products_item.dart';

class AdvProductList extends StatelessWidget {
  const AdvProductList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: List.generate(4, (index) => AdvProductsItem())),
    );
  }
}
