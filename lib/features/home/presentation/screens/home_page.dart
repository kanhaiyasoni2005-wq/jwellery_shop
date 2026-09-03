import 'package:flutter/material.dart';
import 'package:jwellery_shop/app/constants/app_colours.dart';
import 'package:jwellery_shop/app/constants/app_textstyle.dart';
import 'package:jwellery_shop/features/home/data/product_model.dart';
import 'package:jwellery_shop/features/home/domain/product_provider.dart';
import 'package:jwellery_shop/features/home/presentation/widget/custom_catagory.dart';
import 'package:jwellery_shop/features/home/presentation/widget/product_widget.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
  super.initState();
  // addProducts();
  context.read<ProductProvider>().getProduct();}

  final List<Map<String, dynamic>> upload = [
  {
    "name": "Gold Necklace",
    "image": "https://example.com/gold-necklace.jpg",
    "description": "Beautiful 22K gold necklace for women.",
    "catagory": "Necklace",
    "price": 45000,
  },
  {
    "name": "Diamond Ring",
    "image": "https://example.com/diamond-ring.jpg",
    "description": "Elegant diamond ring with a premium finish.",
    "catagory": "Rings",
    "price": 28000,
  },
  {
    "name": "Gold Earrings",
    "image": "https://example.com/gold-earrings.jpg",
    "description": "Stylish gold earrings suitable for daily wear.",
    "catagory": "Earrings",
    "price": 15000,
  },
  {
    "name": "Silver Bracelet",
    "image": "https://example.com/silver-bracelet.jpg",
    "description": "Premium silver bracelet with a modern design.",
    "catagory": "Bracelets",
    "price": 5500,
  },
  {
    "name": "Pearl Necklace",
    "image": "https://example.com/pearl-necklace.jpg",
    "description": "Classic pearl necklace for special occasions.",
    "catagory": "Necklace",
    "price": 12000,
  },
  {
    "name": "Gold Bangles",
    "image": "https://example.com/gold-bangles.jpg",
    "description": "Traditional gold bangles with beautiful detailing.",
    "catagory": "Bangles",
    "price": 32000,
  },
  {
    "name": "Diamond Earrings",
    "image": "https://example.com/diamond-earrings.jpg",
    "description": "Premium diamond earrings with an elegant look.",
    "catagory": "Earrings",
    "price": 35000,
  },
  {
    "name": "Silver Ring",
    "image": "https://example.com/silver-ring.jpg",
    "description": "Minimal silver ring for everyday styling.",
    "catagory": "Rings",
    "price": 2500,
  },
];


  @override 
  Widget build (BuildContext context){

  final product = context.watch<ProductProvider>().product;
    return Scaffold(
      appBar: AppBar(
        title: Text("Aurora X"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: AppColors.primary,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Card(
                      
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(Icons.search),
                        ),
                        Text("Search gold,diamond collection..",softWrap: true,),
                       
        
                        
                      ],
                    )),
                  ),
                   SizedBox(height: 10,),
                        AspectRatio(aspectRatio: 16 / 9,
                        child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpkrwplNnrOPoZN2NYr8ME0ihNMjVsQayjndbPkWrZqQAlP-y7grCSOLGq&s=10",fit: BoxFit.cover,),),
        
                ],
              ),
            ),

            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text("Shope By Catagory",style: AppTextStyles.sectionTitle,),

            ),
            SizedBox(
              height: 120,
              child: ListView(
                
                scrollDirection: Axis.horizontal,
                children: [
                         
                     Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: CustomCatagory(icon: "assets/images/Bangle.svg", name: "Bangles",color: AppColors.pink,),
                     ),
                    
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomCatagory(icon: "assets/images/Earrings.svg", name: "Earrings",color: AppColors.teal,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomCatagory(icon: "assets/images/necklace.svg", name: "Necklace", color: AppColors.dark,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomCatagory(icon: "assets/images/Ring.svg", name: "Rings", color: AppColors.slate,),
                ),
              
                  
                ],
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("New Arrivals",style: AppTextStyles.sectionTitle,),
            ),
            product.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: product.length,
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 200,
                        mainAxisExtent: 200,
                        childAspectRatio: 0.75,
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
                  ),
          ],
        ),
      ),

    );
    
    

  }
  
 Future<void> addProducts() async {

  for (final data in upload) {

    final product = ProductModel.fromjson(data);

    await context
        .read<ProductProvider>()
        .addProduct(product);
  }
}
  
}