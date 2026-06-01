class Place {
  final String id;
  final String name;
  final String category; // 'cuisine', 'scenic', 'lifestyle', 'nature'
  final String description;
  final String address;
  final String hours;
  final String closedDay;
  final String contact;
  final String type; // e.g. 'Cafe', 'Restaurant', etc.
  final bool isHalal;
  final String headerImage;
  final List<String> galleryImages;
  final String? parkingImage;
  final List<String> poseImages;   // for scenic/nature
  final List<String> mixImages;    // for lifestyle

  const Place({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.address,
    this.hours = '',
    this.closedDay = '',
    this.contact = '',
    this.type = '',
    this.isHalal = true,
    required this.headerImage,
    this.galleryImages = const [],
    this.parkingImage,
    this.poseImages = const [],
    this.mixImages = const [],
  });

  bool get hasParkingInfo => parkingImage != null;
  bool get hasPoseInfo => poseImages.isNotEmpty;
  bool get hasMixInfo => mixImages.isNotEmpty;
  bool get hasGallery => galleryImages.isNotEmpty;
}
