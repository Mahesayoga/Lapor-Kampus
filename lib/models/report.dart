enum ReportStatus {
  submitted,
  inReview,
  resolved,
  archived,
}

class Report {
  final String id;
  final String title;
  final String description;
  final String category;
  final String locationName;
  final double? latitude;
  final double? longitude;
  final String? photoUrl;
  final bool isAnonymous;
  final ReportStatus status;
  final DateTime createdAt;

  const Report({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.locationName,
    this.latitude,
    this.longitude,
    this.photoUrl,
    this.isAnonymous = false,
    this.status = ReportStatus.submitted,
    required this.createdAt,
  });

  Report copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? locationName,
    double? latitude,
    double? longitude,
    String? photoUrl,
    bool? isAnonymous,
    ReportStatus? status,
    DateTime? createdAt,
  }) {
    return Report(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      locationName: locationName ?? this.locationName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      photoUrl: photoUrl ?? this.photoUrl,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
