bool isUpdateRequired(String min, String current) {
  final minParts = min.split('.').map(int.parse).toList();
  final curParts = current.split('.').map(int.parse).toList();

  for (int i = 0; i < minParts.length; i++) {
    final minVal = minParts[i];
    final curVal = i < curParts.length ? curParts[i] : 0;

    if (minVal > curVal) return true;
    if (minVal < curVal) return false;
  }
  return false;
}
