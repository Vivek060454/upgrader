class UpdateModel {
  final String minVersion;
  final String latestVersion;
  final bool forceUpdate;
  final String storeUrl;

  UpdateModel({
    required this.minVersion,
    required this.latestVersion,
    required this.forceUpdate,
    required this.storeUrl,
  });

  factory UpdateModel.fromJson(Map<String, dynamic> json) {
    return UpdateModel(
      minVersion: json['min_version'],
      latestVersion: json['latest_version'],
      forceUpdate: json['force_update'] == 1,
      storeUrl: json['store_url'],
    );
  }
}
