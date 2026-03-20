class ContentType {
  final String name;
  final String imageUrl;
  bool isSelected;

  ContentType({
    required this.name,
    required this.imageUrl,
    this.isSelected = false,
  });

  ContentType copyWith({bool? isSelected}) {
    return ContentType(
      name: name,
      imageUrl: imageUrl,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
