import 'package:flutter/material.dart';
import 'package:jwellery_shop/app/constants/app_textstyle.dart';

class ProductWidget extends StatelessWidget{
  final String name;
  final String price;
  final String desc;
  final String image;
  const ProductWidget({
    required this.desc, required this.image , required this.name , required this.price, super.key
  });
  @override
  Widget build (BuildContext context){
    return SizedBox(
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
              Expanded(
                child: ClipRRect(
  borderRadius: BorderRadius.circular(10),
  child: Image.network(
    image,
    fit: BoxFit.cover,
    errorBuilder: (_, __, ___) =>
        const Icon(Icons.broken_image),
  ),
)
              ),
          
           
     
            // SizedBox(height: 5,),

       
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(name),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(desc),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(price,style:  AppTextStyles.price,),
                )
                  
              
            
            
        
          ],
        ),
      ),
    );
  }
}