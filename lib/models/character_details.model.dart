class CharacterDetails {
  final String name;
  final int id;
  final String image;
  final String status;
  final String species;
  final String gender;
  final String origin;
  final String location;
  final String? type;
  final int episodeCount;

  CharacterDetails({
    required this.name,
    required this.id,
    required this.image,
    required this.status,
    required this.species,
    required this.gender,
    required this.origin,
    required this.location,
    required this.type,
    required this.episodeCount,
  });

  factory CharacterDetails.fromMap(Map<String, dynamic> data) {
    return CharacterDetails(
      name: data["name"],
      id: data["id"],
      image: data["image"],
      status: data["status"],
      species: data["species"],
      gender: data["gender"],
      origin: data["origin"]["name"],
      location: data["location"]["name"],
      type: data["type"] == "" ? null : data["type"],
      episodeCount: (data["episode"] as List).length,
    );
  }
}
