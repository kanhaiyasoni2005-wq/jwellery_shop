import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/home/domain/product_provider.dart';
import 'package:jwellery_shop/features/home/presentation/widget/product_widget.dart';
import 'package:provider/provider.dart';

class Catagory extends StatefulWidget {
  final String category;
  const Catagory({super.key, required this.category});

  @override
  State<Catagory> createState() => _CatagoryState();
}

class _CatagoryState extends State<Catagory> {
  @override
  void initState() {
    super.initState();
    context.read<ProductProvider>().getUniqueProducts(widget.category);
  }
  @override
  Widget build(BuildContext context) {
    final product = context.watch<ProductProvider>().uniqueProduct;
    return Scaffold(
      appBar: AppBar(
        title: Text("Catagory"),
      ),
      body:  GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: product.length,
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 200,
                        mainAxisExtent: 200,
                      ),
                      itemBuilder: (context, index) {
                        final data = product[index];
                        return ProductWidget(
                          desc: data.description,
                          image: data.image,
                          name: data.name,
                          price: data.price.toString(),
                        );
                      },
                    ),
    );
  }
}