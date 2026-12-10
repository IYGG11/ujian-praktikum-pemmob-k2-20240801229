class LostItem {
  int id;
  String itemName;
  String description;
  bool isFound;
  double latitude;
  double longitude;

  LostItem({
    required this.id,
    required this.itemName,
    required this.description,
    this.isFound = false,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  factory LostItem.fromJson(Map<String, dynamic> json) {
    return LostItem(
      id: json['id'] ?? 0,
      // data API pakai 'name' & 'body', data lokal pakai 'itemName' & 'description'
      itemName: json['itemName'] ?? json['name'] ?? '',
      description: json['description'] ?? json['body'] ?? '',
      isFound: json['isFound'] ?? false,
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'itemName': itemName,
      'description': description,
      'isFound': isFound,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
