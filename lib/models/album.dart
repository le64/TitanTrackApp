class Album {
  final String trackingId;
  final String titreAlbum;
  final String nomArtiste;
  final String imageAlbum;

  Album({
    required this.trackingId,
    required this.titreAlbum,
    required this.nomArtiste,
    required this.imageAlbum,
  });

  factory Album.fromJson(Map<String, dynamic> json) {
    return Album(
      trackingId: json['trackingId'] ?? '',
      titreAlbum: json['titreAlbum'] ?? '',
      nomArtiste: json['nomArtiste'] ?? '',
      imageAlbum: json['imageAlbum'] ?? '',
    );
  }
}
