import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jwellery_shop/app/constants/app_colours.dart';
import 'package:jwellery_shop/features/home/presentation/screens/catagory.dart';

class CustomCatagory extends StatelessWidget{
  final String icon;
  final String name;
  final Color color;
  const CustomCatagory({required this.icon, required this.name,required this.color, super.key});
 @override
 Widget build(BuildContext context){
  return SizedBox(

    height: 100,
    width: 80,
    child: InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) =>  Catagory(category: name,)));
        // Handle tap event
      },
      child: Column(
        children: [
          Expanded(
            child: Card(
              color: color,
              elevation:  5,
              shape: RoundedRectangleBorder(
                
                borderRadius: BorderRadius.circular(12),
                
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: SvgPicture.asset(icon,color: AppColors.background,fit: BoxFit.contain,),
              ),
            ),
          ),
          SizedBox(height: 5,),
          Text(name)
        ],
      ),
    ),
  );
 }
}