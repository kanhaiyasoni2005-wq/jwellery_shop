class ProductModel {
  final String name;
  final String image;
  final String description;
  final String catagory;
  final int price;
  const ProductModel({required this.catagory,required this.image ,required this.description, required this.name,required this.price });
factory ProductModel.fromjson(Map<String,dynamic>json){
  return ProductModel(catagory: json["catagory"],
   image: json["image"], description: json["description"], name: json["name"], price: json["price"]);
}


Map<String,dynamic> tojson(){
  return{
    "name":name,
    "image":image,
    "description":description,
    "catagory":catagory,
    "price":price,
  };
}
}