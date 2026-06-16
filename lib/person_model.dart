class PopularPeopleResponse {
  final int page;
  final List<Person> results;
  final int totalPages;
  final int totalResults;

  PopularPeopleResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory PopularPeopleResponse.fromJson(Map<String, dynamic> json) {
    return PopularPeopleResponse(
      page: json['page'] ?? 1,
      results:
          (json['results'] as List?)
              ?.map((person) => Person.fromJson(person))
              .toList() ??
          [],
      totalPages: json['total_pages'] ?? 0,
      totalResults: json['total_results'] ?? 0,
    );
  }
}

class Person {
  final int id;
  final String name;
  final String? profilePath;
  final double popularity;
  final String knownForDepartment;

  Person({
    required this.id,
    required this.name,
    this.profilePath,
    required this.popularity,
    required this.knownForDepartment,
  });

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: json['id'],
      name: json['name'] ?? 'Unknown Name',
      profilePath: json['profile_path'],
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      knownForDepartment: json['known_for_department'] ?? '',
    );
  }

  // Helper method to construct the full image URL
  String get imageUrl => profilePath != null
      ? 'https://image.tmdb.org/t/p/w200$profilePath'
      : 'https://via.placeholder.com/150';
}
