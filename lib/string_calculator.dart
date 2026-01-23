class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final parsedInput = _parseInput(numbers);
    final values = _convertToNumbers(parsedInput);

    return _sumValidNumbers(values);
  }

  /// Parses the input and returns a list of number strings
  List<String> _parseInput(String input) {
    final normalized = input.replaceAll('\n', ',');
    return normalized.split(',').where((s) => s.isNotEmpty).toList();
  }

  /// Converts string values to integers
  List<int> _convertToNumbers(List<String> parts) {
    return parts.map(int.parse).toList();
  }

  /// Numbers Sum
  int _sumValidNumbers(List<int> numbers) {
    return numbers.fold(0, (sum, n) => sum + n);
  }
}