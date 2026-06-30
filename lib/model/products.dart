class products{
  final int? id;
  final String title;
  final String slug;
  final int? price;
  final String description;

  products({
      this.id,
      required this.title,
      required this.slug,
      this.price,
      required this.description});

  factory products.fromJson(Map<String,dynamic>json){
    return products(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      price: json['price'],
      description: json['description'],
    );
  }
  Map<String, dynamic> toJson() {
    return{
            'id': id,
            'title': title,
            'slug': slug,
            'price': price,
            'description': description,
       };
  }
}