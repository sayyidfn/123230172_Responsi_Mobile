// class CharacterModel {
//   final String fullName;
//   final String nickname;
//   final String hogwartsHouse;
//   final String interpretedBy;
//   final String image;
//   final List<dynamic> children;
//   final String birthdate;

//   CharacterModel({
//     required this.fullName,
//     required this.nickname,
//     required this.hogwartsHouse,
//     required this.interpretedBy,
//     required this.image,
//     required this.children,
//     required this.birthdate,
//   });

//   factory CharacterModel.fromJson(Map<String, dynamic> json) {
//     return CharacterModel(
//       fullName: json['fullName'] ?? 'Unknown',
//       nickname: json['nickname'] ?? 'Unknown',
//       hogwartsHouse: json['hogwartsHouse'] ?? 'Unknown',
//       interpretedBy: json['interpretedBy'] ?? 'Unknown',
//       image: json['image'] ?? '',
//       children: json['children'] ?? [],
//       birthdate: json['birthdate'] ?? 'Unknown',
//     );
//   }
// }

class BookModel {
  final String title;
  final String originalTitle;
  final String releaseDate;
  final String description;
  final String pages;
  final String cover;

  BookModel({
    required this.title,
    required this.originalTitle,
    required this.releaseDate,
    required this.description,
    required this.pages,
    required this.cover,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      title: json['title'] ?? 'Unknown',
      originalTitle: json['originalTitle'] ?? 'Unknown',
      releaseDate: json['releaseDate'] ?? 'Unknown',
      description: json['description'] ?? 'No description available',
      pages: json['pages']?.toString() ?? 'Unknown',
      cover: json['cover'] ?? '',
    );
  }
}
