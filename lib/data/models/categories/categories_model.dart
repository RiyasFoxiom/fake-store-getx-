class CategoriesResponse {
  final int? id;
  final String? name;
  final String? slug;
  final String? image;

  CategoriesResponse({this.id, this.name, this.slug, this.image});

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) =>
      CategoriesResponse(
        id: json["id"],
        name: json["name"],
        slug: json["slug"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "image": image,
  };
}
