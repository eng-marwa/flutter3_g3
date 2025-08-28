extension StringExtension on String {
  String firstLetters() {
    List<String> words = split(' ');
    String firstLetters = '';
    for (var word in words) {
      firstLetters += word[0].toUpperCase();
    }
    return firstLetters;
  }
}
